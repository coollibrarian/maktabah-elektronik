-- ====================================================================
-- Maktabah Elektronik — DDC 340–344 (Hukum Internasional, Tata Negara & Perdata) (Bagian 07 dari 16)
-- Total Entri: 162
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
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '340'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '340',
            'Ilmu Hukum',
            NULL,
            '340 Ilmu Hukum',
            2,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '300' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Hukum"},{"type":"note","text":"Yurisprudensi masuk ke kelas ini."},{"type":"exclusion_note","text":"Jangan digunakan untuk hukum internasional; kelaskan di 341."}]'::jsonb,
            '[{"file":"Kelas 340-349.pdf","page":1,"raw_title":"340 Ilmu Hukum"}]'::jsonb,
            1,
            'Yurisprudensi masuk ke kelas ini.
Jangan digunakan untuk hukum internasional; kelaskan di 341.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '343.001'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '343.001',
            'Filsafat dan Teori Hukum Militer, Filsafat dan Teori Hukum Pertahanan, Filsafat dan Teori Hukum Veteran, Filsafat dan',
            NULL,
            '343.001 Filsafat dan Teori Hukum Militer, Filsafat dan Teori Hukum Pertahanan, Filsafat dan Teori Hukum Veteran, Filsafat dan',
            2,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '300' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Hukum"},{"type":"note","text":"Teori Hukum Kepemilikan Umum, Filsafat dan Teori Hukum Keuangan Negara, Filsafat dan Teori Hukum Pajak, Filsafat dan"},{"type":"note","text":"Teori Hukum Perdagangan, Filsafat dan Teori Hukum Industri"}]'::jsonb,
            '[{"file":"Kelas 340-349.pdf","page":19,"raw_title":"343.001 Filsafat dan Teori Hukum Militer, Filsafat dan Teori Hukum Pertahanan, Filsafat dan Teori Hukum Veteran, Filsafat dan"}]'::jsonb,
            19,
            'Teori Hukum Kepemilikan Umum, Filsafat dan Teori Hukum Keuangan Negara, Filsafat dan Teori Hukum Pajak, Filsafat dan
Teori Hukum Perdagangan, Filsafat dan Teori Hukum Industri'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '343.01'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '343.01',
            'Hukum Militer dan Hukum Pertahanan',
            NULL,
            '343.01 Hukum Militer dan Hukum Pertahanan',
            2,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '300' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Hukum"},{"type":"note","text":"Pengadilan militer, mahkamah militer masuk ke kelas ini."},{"type":"note","text":"Berdasarkan instruksi DDC Edisi 23 Jadwal Volume 2 halaman 553 - 558: gunakan 343.59801 untuk hukum militer, undang-undang"},{"type":"note","text":"militer, hukum pertahanan, undang-undang pertahanan, pengadilan militer, dan mahkamah militer di indonesia."},{"type":"note","text":"Begitu juga keamanan nasional."},{"type":"exclusion_note","text":"Jangan digunakan untuk karya komprehensif tentang pengadilan; kelaskan di 347.01."}]'::jsonb,
            '[{"file":"Kelas 340-349.pdf","page":19,"raw_title":"343.01 Hukum Militer dan Hukum Pertahanan"}]'::jsonb,
            19,
            'Pengadilan militer, mahkamah militer masuk ke kelas ini.
Berdasarkan instruksi DDC Edisi 23 Jadwal Volume 2 halaman 553 - 558: gunakan 343.59801 untuk hukum militer, undang-undang
militer, hukum pertahanan, undang-undang pertahanan, pengadilan militer, dan mahkamah militer di indonesia.
Begitu juga keamanan nasional.
Jangan digunakan untuk karya komprehensif tentang pengadilan; kelaskan di 347.01.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '343.001 - 343.008'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '343.001 - 343.008',
            'Subdivisi Standar dari Hukum Militer, Hukum Pertahanan, Hukum Veteran, Hukum Kepemilikan Umum,',
            NULL,
            '343.001 - 343.008 Subdivisi Standar dari Hukum Militer, Hukum Pertahanan, Hukum Veteran, Hukum Kepemilikan Umum,',
            2,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '300' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'number_range',
            'verified',
            'pending',
            TRUE,
            FALSE,
            '[{"type":"group_header","text":"Ilmu Hukum"},{"type":"note","text":"Hukum Keuangan Negara, Hukum Pajak, Hukum Perdagangan, Hukum Industri"}]'::jsonb,
            '[{"file":"Kelas 340-349.pdf","page":19,"raw_title":"343.001 - 343.008 Subdivisi Standar dari Hukum Militer, Hukum Pertahanan, Hukum Veteran, Hukum Kepemilikan Umum,"}]'::jsonb,
            19,
            'Hukum Keuangan Negara, Hukum Pajak, Hukum Perdagangan, Hukum Industri'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '343.002'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '343.002',
            'Aneka Ragam Hukum Militer, Aneka Ragam Hukum Pertahanan, Aneka Ragam Hukum Veteran, Aneka Ragam Hukum',
            NULL,
            '343.002 Aneka Ragam Hukum Militer, Aneka Ragam Hukum Pertahanan, Aneka Ragam Hukum Veteran, Aneka Ragam Hukum',
            2,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '300' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Hukum"},{"type":"note","text":"Kepemilikan Umum, Aneka Ragam Hukum Keuangan Negara, Aneka Ragam Hukum Pajak, Aneka Ragam Hukum Perdagangan,"},{"type":"note","text":"Aneka Ragam Hukum Industri"},{"type":"note","text":"Hukum Militer, Hukum Pertahanan, Hukum Veteran, Hukum Kepemilikan Umum, Hukum"},{"type":"note","text":"Keuangan Negara"}]'::jsonb,
            '[{"file":"Kelas 340-349.pdf","page":19,"raw_title":"343.002 Aneka Ragam Hukum Militer, Aneka Ragam Hukum Pertahanan, Aneka Ragam Hukum Veteran, Aneka Ragam Hukum"}]'::jsonb,
            19,
            'Kepemilikan Umum, Aneka Ragam Hukum Keuangan Negara, Aneka Ragam Hukum Pajak, Aneka Ragam Hukum Perdagangan,
Aneka Ragam Hukum Industri
Hukum Militer, Hukum Pertahanan, Hukum Veteran, Hukum Kepemilikan Umum, Hukum
Keuangan Negara'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '343.02'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '343.02',
            'Hukum Hak Milik Umum, Undang-Undang Kepemilikan Umum',
            NULL,
            '343.02 Hukum Hak Milik Umum, Undang-Undang Kepemilikan Umum',
            2,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '300' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Hukum"},{"type":"note","text":"Berdasarkan instruksi DDC Edisi 23 Jadwal Volume 2 halaman 553 - 558: gunakan 343.59802 untuk hukum kepemilikan umum dan"},{"type":"note","text":"undang-undang kepemilikan umum di Indonesia."}]'::jsonb,
            '[{"file":"Kelas 340-349.pdf","page":20,"raw_title":"343.02 Hukum Hak Milik Umum, Undang-Undang Kepemilikan Umum"}]'::jsonb,
            20,
            'Berdasarkan instruksi DDC Edisi 23 Jadwal Volume 2 halaman 553 - 558: gunakan 343.59802 untuk hukum kepemilikan umum dan
undang-undang kepemilikan umum di Indonesia.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '343.2'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '343.2',
            'Hukum Organisasi dengan Pemerintahan Regional',
            NULL,
            '343.2 Hukum Organisasi dengan Pemerintahan Regional',
            2,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '300' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Hukum"},{"type":"note","text":"Tambahkan pada nomor dasar 343.2 notasi 3 - 9 dari Tabel 2 ."},{"type":"example","text":"Contoh: kumpulan undang-undang Uni Eropa 343.24, kumpulan undang-undang negara-negara ASEAN 343.259."}]'::jsonb,
            '[{"file":"Kelas 340-349.pdf","page":24,"raw_title":"343.2 Hukum Organisasi dengan Pemerintahan Regional"}]'::jsonb,
            24,
            'Tambahkan pada nomor dasar 343.2 notasi 3 - 9 dari Tabel 2 .
Contoh: kumpulan undang-undang Uni Eropa 343.24, kumpulan undang-undang negara-negara ASEAN 343.259.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '343.03'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '343.03',
            'Hukum dan Keuangan Negara',
            NULL,
            '343.03 Hukum dan Keuangan Negara',
            2,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '300' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Hukum"},{"type":"note","text":"Hukum keuangan internasional masuk ke kelas ini."},{"type":"note","text":"Berdasarkan instruksi DDC Edisi 23 Jadwal Volume 2 halaman 553 - 558: gunakan 343.59803 untuk hukum keuangan negara dan"},{"type":"note","text":"undang-undang keuangan negara di Indonesia."}]'::jsonb,
            '[{"file":"Kelas 340-349.pdf","page":20,"raw_title":"343.03 Hukum dan Keuangan Negara"}]'::jsonb,
            20,
            'Hukum keuangan internasional masuk ke kelas ini.
Berdasarkan instruksi DDC Edisi 23 Jadwal Volume 2 halaman 553 - 558: gunakan 343.59803 untuk hukum keuangan negara dan
undang-undang keuangan negara di Indonesia.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '343.3 - 343.9'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '343.3 - 343.9',
            'Kumpulan Undang-Undang di Jurisdiksi dan Wilayah Tertentu',
            NULL,
            '343.3 - 343.9 Kumpulan Undang-Undang di Jurisdiksi dan Wilayah Tertentu',
            2,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '300' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'number_range',
            'verified',
            'pending',
            TRUE,
            FALSE,
            '[{"type":"group_header","text":"Ilmu Hukum"},{"type":"note","text":"Tambahkan pada nomor dasar 343 notasi 3 - 9 dari Tabel 2 ."},{"type":"example","text":"Contoh: kumpulan hukum publik Australia 343.94."},{"type":"note","text":"Tambahkan pada nomor dasar 343 mengikuti 343.01 - 343.09."},{"type":"example","text":"Contoh: hukum militer di Indonesia 343.59801, hukum pajak di Indonesia 343.59804."}]'::jsonb,
            '[{"file":"Kelas 340-349.pdf","page":24,"raw_title":"343.3 - 343.9 Kumpulan Undang-Undang di Jurisdiksi dan Wilayah Tertentu"}]'::jsonb,
            24,
            'Tambahkan pada nomor dasar 343 notasi 3 - 9 dari Tabel 2 .
Contoh: kumpulan hukum publik Australia 343.94.
Tambahkan pada nomor dasar 343 mengikuti 343.01 - 343.09.
Contoh: hukum militer di Indonesia 343.59801, hukum pajak di Indonesia 343.59804.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '343.04'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '343.04',
            'Hukum Pajak, Undang-Undang Pajak',
            NULL,
            '343.04 Hukum Pajak, Undang-Undang Pajak',
            2,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '300' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Hukum"},{"type":"note","text":"Berdasarkan instruksi DDC Edisi 23 Jadwal Volume 2 halaman 553 - 558: gunakan 343.59804 untuk hukum pajak dan undang-undang"},{"type":"note","text":"pajak di Indonesia."}]'::jsonb,
            '[{"file":"Kelas 340-349.pdf","page":21,"raw_title":"343.04 Hukum Pajak, Undang-Undang Pajak"}]'::jsonb,
            21,
            'Berdasarkan instruksi DDC Edisi 23 Jadwal Volume 2 halaman 553 - 558: gunakan 343.59804 untuk hukum pajak dan undang-undang
pajak di Indonesia.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '343.07'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '343.07',
            'Regulasi Ekonomi, Peraturan Kegiatan Ekonomi, Undang-Undang Ekonomi',
            NULL,
            '343.07 Regulasi Ekonomi, Peraturan Kegiatan Ekonomi, Undang-Undang Ekonomi',
            2,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '300' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Hukum"},{"type":"note","text":"Hukum industri, undang-undang industri, regulasi industri, peraturan kegiatan industri masuk ke kelas ini."},{"type":"note","text":"Berdasarkan instruksi DDC Edisi 23 Jadwal Volume 2 halaman 553 - 558: gunakan 343.59807 untuk hukum ekonomi, undang-undang"},{"type":"note","text":"ekonomi, hukum industri, dan undang-undang industri di Indonesia."}]'::jsonb,
            '[{"file":"Kelas 340-349.pdf","page":21,"raw_title":"343.07 Regulasi Ekonomi, Peraturan Kegiatan Ekonomi, Undang-Undang Ekonomi"}]'::jsonb,
            21,
            'Hukum industri, undang-undang industri, regulasi industri, peraturan kegiatan industri masuk ke kelas ini.
Berdasarkan instruksi DDC Edisi 23 Jadwal Volume 2 halaman 553 - 558: gunakan 343.59807 untuk hukum ekonomi, undang-undang
ekonomi, hukum industri, dan undang-undang industri di Indonesia.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '343.08'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '343.08',
            'Regulasi Perdagangan, Peraturan Perdagangan',
            NULL,
            '343.08 Regulasi Perdagangan, Peraturan Perdagangan',
            2,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '300' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Hukum"},{"type":"note","text":"Hukum dagang, hukum perdagangan masuk ke kelas ini."},{"type":"note","text":"Begitu juga hukum garansi."},{"type":"note","text":"Berdasarkan instruksi DDC Edisi 23 Jadwal Volume 2 halaman 553 - 558: gunakan 343.59808 untuk hukum perdagangan dan undang-"},{"type":"note","text":"undang perdagangan di Indonesia."},{"type":"note","text":"Regulasi Pengawasan Utilitas Umum"}]'::jsonb,
            '[{"file":"Kelas 340-349.pdf","page":21,"raw_title":"343.08 Regulasi Perdagangan, Peraturan Perdagangan"}]'::jsonb,
            21,
            'Hukum dagang, hukum perdagangan masuk ke kelas ini.
Begitu juga hukum garansi.
Berdasarkan instruksi DDC Edisi 23 Jadwal Volume 2 halaman 553 - 558: gunakan 343.59808 untuk hukum perdagangan dan undang-
undang perdagangan di Indonesia.
Regulasi Pengawasan Utilitas Umum'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '343.09'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '343.09',
            'Regulasi Pengawasan Utilitas Umum',
            NULL,
            '343.09 Regulasi Pengawasan Utilitas Umum',
            2,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '300' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Hukum"},{"type":"note","text":"Hukum fasilitas publik, undang-undang fasilitas umum masuk ke kelas ini."},{"type":"note","text":"Berdasarkan instruksi DDC Edisi 23 Jadwal Volume 2 halaman 553 - 558: gunakan 343.59809 untuk hukum fasilitas umum dan undang-"},{"type":"note","text":"undang fasilitas umum di Indonesia."}]'::jsonb,
            '[{"file":"Kelas 340-349.pdf","page":22,"raw_title":"343.09 Regulasi Pengawasan Utilitas Umum"}]'::jsonb,
            22,
            'Hukum fasilitas publik, undang-undang fasilitas umum masuk ke kelas ini.
Berdasarkan instruksi DDC Edisi 23 Jadwal Volume 2 halaman 553 - 558: gunakan 343.59809 untuk hukum fasilitas umum dan undang-
undang fasilitas umum di Indonesia.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '343.598'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '343.598',
            'Kumpulan Peraturan Publik dan Undang-Undang Publik di Indonesia',
            NULL,
            '343.598 Kumpulan Peraturan Publik dan Undang-Undang Publik di Indonesia',
            2,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '300' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Hukum"},{"type":"note","text":"Hukum Perburuhan, Hukum Layanan Sosial, Hukum Pendidikan, Hukum Kebudayaan"}]'::jsonb,
            '[{"file":"Kelas 340-349.pdf","page":25,"raw_title":"343.598 Kumpulan Peraturan Publik dan Undang-Undang Publik di Indonesia"}]'::jsonb,
            25,
            'Hukum Perburuhan, Hukum Layanan Sosial, Hukum Pendidikan, Hukum Kebudayaan'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '344.001'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '344.001',
            'Filsafat dan Teori Hukum Perburuhan, Filsafat dan Teori Hukum Layanan Sosial, Filsafat dan Teori Hukum Pendidikan,',
            NULL,
            '344.001 Filsafat dan Teori Hukum Perburuhan, Filsafat dan Teori Hukum Layanan Sosial, Filsafat dan Teori Hukum Pendidikan,',
            2,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '300' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Hukum"},{"type":"note","text":"Filsafat dan Teori Hukum Kebudayaan"}]'::jsonb,
            '[{"file":"Kelas 340-349.pdf","page":25,"raw_title":"344.001 Filsafat dan Teori Hukum Perburuhan, Filsafat dan Teori Hukum Layanan Sosial, Filsafat dan Teori Hukum Pendidikan,"}]'::jsonb,
            25,
            'Filsafat dan Teori Hukum Kebudayaan'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '344.01'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '344.01',
            'Hukum Buruh, Hukum Perburuhan, Undang-Undang Buruh, Undang-Undang Perburuhan',
            NULL,
            '344.01 Hukum Buruh, Hukum Perburuhan, Undang-Undang Buruh, Undang-Undang Perburuhan',
            2,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '300' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Hukum"},{"type":"note","text":"Hukum ketenagakerjaan, undang-undang ketenagakerjaan, hukum tenaga kerja, undang-undang tenaga kerja masuk ke kelas ini."},{"type":"note","text":"Berdasarkan instruksi DDC Edisi 23 Jadwal Volume 2 halaman 553 - 558: gunakan 344.59801 untuk hukum perburuhan, undang-"},{"type":"note","text":"undang perburuhan, hukum ketenagakerjaan, undang-undang ketenagakerjaan, hukum tenaga kerja, undang-undang tenaga kerja di"},{"type":"note","text":"Indonesia."}]'::jsonb,
            '[{"file":"Kelas 340-349.pdf","page":25,"raw_title":"344.01 Hukum Buruh, Hukum Perburuhan, Undang-Undang Buruh, Undang-Undang Perburuhan"}]'::jsonb,
            25,
            'Hukum ketenagakerjaan, undang-undang ketenagakerjaan, hukum tenaga kerja, undang-undang tenaga kerja masuk ke kelas ini.
Berdasarkan instruksi DDC Edisi 23 Jadwal Volume 2 halaman 553 - 558: gunakan 344.59801 untuk hukum perburuhan, undang-
undang perburuhan, hukum ketenagakerjaan, undang-undang ketenagakerjaan, hukum tenaga kerja, undang-undang tenaga kerja di
Indonesia.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '344.1'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '344.1',
            'Wilayah Sosioekonomi',
            NULL,
            '344.1 Wilayah Sosioekonomi',
            2,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '300' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Hukum"},{"type":"note","text":"Tambahkan pada nomor dasar 344.1 dengan mengikuti angka 17 notasi 171-177 dari Tabel 2 ."},{"type":"example","text":"Contoh: hukum sosial di negara berkembang 344.124 (bukan 322.1724)."}]'::jsonb,
            '[{"file":"Kelas 340-349.pdf","page":32,"raw_title":"344.1 Wilayah Sosioekonomi"}]'::jsonb,
            32,
            'Tambahkan pada nomor dasar 344.1 dengan mengikuti angka 17 notasi 171-177 dari Tabel 2 .
Contoh: hukum sosial di negara berkembang 344.124 (bukan 322.1724).'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '344.001 - 344.008'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '344.001 - 344.008',
            'Subdivisi Standar dari Hukum Perburuhan, Hukum Layanan Sosial, Hukum Pendidikan, Hukum Kebudayaan',
            NULL,
            '344.001 - 344.008 Subdivisi Standar dari Hukum Perburuhan, Hukum Layanan Sosial, Hukum Pendidikan, Hukum Kebudayaan',
            2,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '300' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'number_range',
            'verified',
            'pending',
            TRUE,
            FALSE,
            '[{"type":"group_header","text":"Ilmu Hukum"}]'::jsonb,
            '[{"file":"Kelas 340-349.pdf","page":25,"raw_title":"344.001 - 344.008 Subdivisi Standar dari Hukum Perburuhan, Hukum Layanan Sosial, Hukum Pendidikan, Hukum Kebudayaan"}]'::jsonb,
            25,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '344.002'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '344.002',
            'Aneka Ragam Hukum Perburuhan, Aneka Ragam Hukum Layanan Sosial, Aneka Ragam Hukum Pendidikan, Aneka',
            NULL,
            '344.002 Aneka Ragam Hukum Perburuhan, Aneka Ragam Hukum Layanan Sosial, Aneka Ragam Hukum Pendidikan, Aneka',
            2,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '300' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Hukum"},{"type":"note","text":"Ragam Hukum Kebudayaan"},{"type":"note","text":"Hukum Perburuhan dan Hukum Layanan Sosial"}]'::jsonb,
            '[{"file":"Kelas 340-349.pdf","page":25,"raw_title":"344.002 Aneka Ragam Hukum Perburuhan, Aneka Ragam Hukum Layanan Sosial, Aneka Ragam Hukum Pendidikan, Aneka"}]'::jsonb,
            25,
            'Ragam Hukum Kebudayaan
Hukum Perburuhan dan Hukum Layanan Sosial'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '344.02'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '344.02',
            'Hukum Asuransi Sosial, Undang-Undang Asuransi Sosial',
            NULL,
            '344.02 Hukum Asuransi Sosial, Undang-Undang Asuransi Sosial',
            2,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '300' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Hukum"},{"type":"note","text":"Berdasarkan instruksi DDC Edisi 23 Jadwal Volume 2 halaman 553 - 558: gunakan 344.59802 untuk hukum asuransi sosial dan"},{"type":"note","text":"undang-undang asuransi sosial di Indonesia."}]'::jsonb,
            '[{"file":"Kelas 340-349.pdf","page":26,"raw_title":"344.02 Hukum Asuransi Sosial, Undang-Undang Asuransi Sosial"}]'::jsonb,
            26,
            'Berdasarkan instruksi DDC Edisi 23 Jadwal Volume 2 halaman 553 - 558: gunakan 344.59802 untuk hukum asuransi sosial dan
undang-undang asuransi sosial di Indonesia.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '344.2'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '344.2',
            'Hukum Organisasi dengan Pemerintahan Regional',
            NULL,
            '344.2 Hukum Organisasi dengan Pemerintahan Regional',
            2,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '300' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Hukum"},{"type":"note","text":"Tambahkan pada nomor dasar 344.2 notasi 3 - 9 dari Tabel 2 ."},{"type":"example","text":"Contoh: kumpulan undang-undang Uni Eropa 344.24, kumpulan undang-undang negara-negara ASEAN 344.259."}]'::jsonb,
            '[{"file":"Kelas 340-349.pdf","page":32,"raw_title":"344.2 Hukum Organisasi dengan Pemerintahan Regional"}]'::jsonb,
            32,
            'Tambahkan pada nomor dasar 344.2 notasi 3 - 9 dari Tabel 2 .
Contoh: kumpulan undang-undang Uni Eropa 344.24, kumpulan undang-undang negara-negara ASEAN 344.259.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '344.03'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '344.03',
            'Hukum Layanan Sosial, Hukum Kesejahteraan Sosial',
            NULL,
            '344.03 Hukum Layanan Sosial, Hukum Kesejahteraan Sosial',
            2,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '300' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Hukum"},{"type":"note","text":"Undang-undang anak, undang-undang perlindungan anak masuk ke kelas ini."},{"type":"note","text":"Berdasarkan instruksi DDC Edisi 23 Jadwal Volume 2 halaman 553 - 558: gunakan 344.59803 untuk hukum layanan sosial, undang-"},{"type":"note","text":"undang layanan sosial, hukum perlindungan anak, undang-undang perlindungan anak di indonesia."}]'::jsonb,
            '[{"file":"Kelas 340-349.pdf","page":26,"raw_title":"344.03 Hukum Layanan Sosial, Hukum Kesejahteraan Sosial"}]'::jsonb,
            26,
            'Undang-undang anak, undang-undang perlindungan anak masuk ke kelas ini.
Berdasarkan instruksi DDC Edisi 23 Jadwal Volume 2 halaman 553 - 558: gunakan 344.59803 untuk hukum layanan sosial, undang-
undang layanan sosial, hukum perlindungan anak, undang-undang perlindungan anak di indonesia.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '344.3 - 344.9'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '344.3 - 344.9',
            'Hukum Sosial di Jurisdiksi dan Wilayah Tertentu',
            NULL,
            '344.3 - 344.9 Hukum Sosial di Jurisdiksi dan Wilayah Tertentu',
            2,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '300' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'number_range',
            'verified',
            'pending',
            TRUE,
            FALSE,
            '[{"type":"group_header","text":"Ilmu Hukum"},{"type":"note","text":"Tambahkan nomor dasar 344 notasi 3 - 9 dari Tabel 2 ."},{"type":"example","text":"Contoh: hukum sosial Australia 344.94."},{"type":"note","text":"Tambahkan nomor dasar 344 mengikuti 344.01 - 344.09."},{"type":"example","text":"Contoh: hukum buruh di Indonesia 344.59801, hukum kesehatan di Indonesia 344.59804."},{"type":"note","text":"Hukum Pidana"}]'::jsonb,
            '[{"file":"Kelas 340-349.pdf","page":32,"raw_title":"344.3 - 344.9 Hukum Sosial di Jurisdiksi dan Wilayah Tertentu"}]'::jsonb,
            32,
            'Tambahkan nomor dasar 344 notasi 3 - 9 dari Tabel 2 .
Contoh: hukum sosial Australia 344.94.
Tambahkan nomor dasar 344 mengikuti 344.01 - 344.09.
Contoh: hukum buruh di Indonesia 344.59801, hukum kesehatan di Indonesia 344.59804.
Hukum Pidana'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '344.04'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '344.04',
            'Hukum Kesehatan Umum, Regulasi Kesehatan Umum',
            NULL,
            '344.04 Hukum Kesehatan Umum, Regulasi Kesehatan Umum',
            2,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '300' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Hukum"},{"type":"note","text":"Karya komprehensif tentang kesehatan publik masuk ke kelas ini."},{"type":"note","text":"Berdasarkan instruksi DDC Edisi 23 Jadwal Volume 2 halaman 553 - 558: gunakan 344.59804 untuk hukum kesehatan umum dan"},{"type":"note","text":"undang-undang kesehatan umum di Indonesia."}]'::jsonb,
            '[{"file":"Kelas 340-349.pdf","page":26,"raw_title":"344.04 Hukum Kesehatan Umum, Regulasi Kesehatan Umum"}]'::jsonb,
            26,
            'Karya komprehensif tentang kesehatan publik masuk ke kelas ini.
Berdasarkan instruksi DDC Edisi 23 Jadwal Volume 2 halaman 553 - 558: gunakan 344.59804 untuk hukum kesehatan umum dan
undang-undang kesehatan umum di Indonesia.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '344.06'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '344.06',
            'Hukum Pekerjaan Umum',
            NULL,
            '344.06 Hukum Pekerjaan Umum',
            2,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '300' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Hukum"},{"type":"note","text":"Berdasarkan instruksi DDC Edisi 23 Jadwal Volume 2 halaman 553 - 558: gunakan 344.59806 untuk hukum pekerjaan umum dan"},{"type":"note","text":"undang-undang pekerjaan umum di Indonesia."},{"type":"note","text":"Hukum Pendidikan dan Hukum Kebudayaan"}]'::jsonb,
            '[{"file":"Kelas 340-349.pdf","page":29,"raw_title":"344.06 Hukum Pekerjaan Umum"}]'::jsonb,
            29,
            'Berdasarkan instruksi DDC Edisi 23 Jadwal Volume 2 halaman 553 - 558: gunakan 344.59806 untuk hukum pekerjaan umum dan
undang-undang pekerjaan umum di Indonesia.
Hukum Pendidikan dan Hukum Kebudayaan'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '344.07'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '344.07',
            'Hukum Pendidikan',
            NULL,
            '344.07 Hukum Pendidikan',
            2,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '300' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Hukum"},{"type":"note","text":"Hukum sekolah, undang-undang sekolah, undang-undang pendidikan masuk ke kelas ini."},{"type":"note","text":"Berdasarkan instruksi DDC Edisi 23 Jadwal Volume 2 halaman 553 - 558: gunakan 344.59807 untuk hukum pendidikan dan undang-"},{"type":"note","text":"undang pendidikan di Indonesia."}]'::jsonb,
            '[{"file":"Kelas 340-349.pdf","page":29,"raw_title":"344.07 Hukum Pendidikan"}]'::jsonb,
            29,
            'Hukum sekolah, undang-undang sekolah, undang-undang pendidikan masuk ke kelas ini.
Berdasarkan instruksi DDC Edisi 23 Jadwal Volume 2 halaman 553 - 558: gunakan 344.59807 untuk hukum pendidikan dan undang-
undang pendidikan di Indonesia.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '344.09'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '344.09',
            'Hukum Kebudayaan dan Hukum Agama',
            NULL,
            '344.09 Hukum Kebudayaan dan Hukum Agama',
            2,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '300' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Hukum"},{"type":"note","text":"Hukum dan undang-undang yang berkaitan dengan budaya dan agama atau hukum dan undang-undang yang berkaitan dengan"},{"type":"note","text":"budaya saja masuk ke kelas ini."},{"type":"note","text":"Berdasarkan instruksi DDC Edisi 23 Jadwal Volume 2 halaman 553 - 558: gunakan 344.59809 untuk hukum kebudayaan dan agama"},{"type":"note","text":"dan undang-undang kebudayaan dan agama di Indonesia."},{"type":"exclusion_note","text":"Jangan digunakan untuk hukum dan undang-undang yang berkaitan dengan agama saja; kelaskan di 344.096."}]'::jsonb,
            '[{"file":"Kelas 340-349.pdf","page":30,"raw_title":"344.09 Hukum Kebudayaan dan Hukum Agama"}]'::jsonb,
            30,
            'Hukum dan undang-undang yang berkaitan dengan budaya dan agama atau hukum dan undang-undang yang berkaitan dengan
budaya saja masuk ke kelas ini.
Berdasarkan instruksi DDC Edisi 23 Jadwal Volume 2 halaman 553 - 558: gunakan 344.59809 untuk hukum kebudayaan dan agama
dan undang-undang kebudayaan dan agama di Indonesia.
Jangan digunakan untuk hukum dan undang-undang yang berkaitan dengan agama saja; kelaskan di 344.096.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '340.1'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '340.1',
            'Filsafat dan Teori Ilmu Hukum',
            NULL,
            '340.1 Filsafat dan Teori Ilmu Hukum',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '340' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Hukum"},{"type":"note","text":"Metodologi hukum, pemikiran ilmu hukum masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 340-349.pdf","page":3,"raw_title":"340.1 Filsafat dan Teori Ilmu Hukum"}]'::jsonb,
            3,
            'Metodologi hukum, pemikiran ilmu hukum masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '340.2'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '340.2',
            'Hukum Perbandingan',
            NULL,
            '340.2 Hukum Perbandingan',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '340' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Hukum"}]'::jsonb,
            '[{"file":"Kelas 340-349.pdf","page":4,"raw_title":"340.2 Hukum Perbandingan"}]'::jsonb,
            4,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '340.02 - 340.09'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '340.02 - 340.09',
            'Subdivisi Standar dari Ilmu Hukum',
            NULL,
            '340.02 - 340.09 Subdivisi Standar dari Ilmu Hukum',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '340' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'number_range',
            'verified',
            'pending',
            TRUE,
            FALSE,
            '[{"type":"group_header","text":"Ilmu Hukum"}]'::jsonb,
            '[{"file":"Kelas 340-349.pdf","page":1,"raw_title":"340.02 - 340.09 Subdivisi Standar dari Ilmu Hukum"}]'::jsonb,
            1,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '340.03'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '340.03',
            'Kamus Ilmu Hukum, Ensiklopedia Ilmu Hukum, Konkordans Ilmu Hukum',
            NULL,
            '340.03 Kamus Ilmu Hukum, Ensiklopedia Ilmu Hukum, Konkordans Ilmu Hukum',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '340' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Hukum"}]'::jsonb,
            '[{"file":"Kelas 340-349.pdf","page":1,"raw_title":"340.03 Kamus Ilmu Hukum, Ensiklopedia Ilmu Hukum, Konkordans Ilmu Hukum"}]'::jsonb,
            1,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '340.3'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '340.3',
            'Pembaharuan Hukum, Reformasi Hukum',
            NULL,
            '340.3 Pembaharuan Hukum, Reformasi Hukum',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '340' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Hukum"}]'::jsonb,
            '[{"file":"Kelas 340-349.pdf","page":4,"raw_title":"340.3 Pembaharuan Hukum, Reformasi Hukum"}]'::jsonb,
            4,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '340.05'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '340.05',
            'Terbitan Berseri Ilmu Hukum, Terbitan Berkala Ilmu Hukum',
            NULL,
            '340.05 Terbitan Berseri Ilmu Hukum, Terbitan Berkala Ilmu Hukum',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '340' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Hukum"},{"type":"note","text":"Majalah ilmu hukum, jurnal ilmu hukum, buletin ilmu hukum masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 340-349.pdf","page":2,"raw_title":"340.05 Terbitan Berseri Ilmu Hukum, Terbitan Berkala Ilmu Hukum"}]'::jsonb,
            2,
            'Majalah ilmu hukum, jurnal ilmu hukum, buletin ilmu hukum masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '340.5'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '340.5',
            'Sistem Hukum',
            NULL,
            '340.5 Sistem Hukum',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '340' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Hukum"}]'::jsonb,
            '[{"file":"Kelas 340-349.pdf","page":4,"raw_title":"340.5 Sistem Hukum"}]'::jsonb,
            4,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '340.06'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '340.06',
            'Organisasi dan Manajemen Ilmu Hukum',
            NULL,
            '340.06 Organisasi dan Manajemen Ilmu Hukum',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '340' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Hukum"}]'::jsonb,
            '[{"file":"Kelas 340-349.pdf","page":2,"raw_title":"340.06 Organisasi dan Manajemen Ilmu Hukum"}]'::jsonb,
            2,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '340.07'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '340.07',
            'Pendidikan Ilmu Hukum, Pelatihan Ilmu Hukum',
            NULL,
            '340.07 Pendidikan Ilmu Hukum, Pelatihan Ilmu Hukum',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '340' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Hukum"},{"type":"note","text":"Pendidikan hukum, pelatihan hukum masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 340-349.pdf","page":2,"raw_title":"340.07 Pendidikan Ilmu Hukum, Pelatihan Ilmu Hukum"}]'::jsonb,
            2,
            'Pendidikan hukum, pelatihan hukum masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '340.09'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '340.09',
            'Sejarah Ilmu Hukum, Sejarah Hukum, Lokasi Geografis Tertentu Ilmu Hukum, Lokasi Geografis Tertentu Hukum',
            NULL,
            '340.09 Sejarah Ilmu Hukum, Sejarah Hukum, Lokasi Geografis Tertentu Ilmu Hukum, Lokasi Geografis Tertentu Hukum',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '340' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Hukum"},{"type":"note","text":"Tambahkan notasi dari Tabel 2 atau Tabel 2 Perluasan Wilayah Indonesia apabila diperlukan."},{"type":"example","text":"Contoh: hukum di Indonesia 340.09598, sejarah ilmu hukum di indonesia 340.09598."}]'::jsonb,
            '[{"file":"Kelas 340-349.pdf","page":2,"raw_title":"340.09 Sejarah Ilmu Hukum, Sejarah Hukum, Lokasi Geografis Tertentu Ilmu Hukum, Lokasi Geografis Tertentu Hukum"}]'::jsonb,
            2,
            'Tambahkan notasi dari Tabel 2 atau Tabel 2 Perluasan Wilayah Indonesia apabila diperlukan.
Contoh: hukum di Indonesia 340.09598, sejarah ilmu hukum di indonesia 340.09598.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '340.9'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '340.9',
            'Konflik Hukum',
            NULL,
            '340.9 Konflik Hukum',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '340' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Hukum"},{"type":"note","text":"Hukum perdata internasional masuk ke kelas ini."},{"type":"exclusion_note","text":"Jangan digunakan untuk hukum perdata saja; kelaskan di 346."},{"type":"note","text":"Hukum Internasional"}]'::jsonb,
            '[{"file":"Kelas 340-349.pdf","page":5,"raw_title":"340.9 Konflik Hukum"}]'::jsonb,
            5,
            'Hukum perdata internasional masuk ke kelas ini.
Jangan digunakan untuk hukum perdata saja; kelaskan di 346.
Hukum Internasional'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '340.021'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '340.021',
            'Statistik Ilmu Hukum, Statistik Hukum',
            NULL,
            '340.021 Statistik Ilmu Hukum, Statistik Hukum',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '340' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Hukum"}]'::jsonb,
            '[{"file":"Kelas 340-349.pdf","page":1,"raw_title":"340.021 Statistik Ilmu Hukum, Statistik Hukum"}]'::jsonb,
            1,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '340.025'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '340.025',
            'Direktori Ilmu Hukum',
            NULL,
            '340.025 Direktori Ilmu Hukum',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '340' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Hukum"}]'::jsonb,
            '[{"file":"Kelas 340-349.pdf","page":1,"raw_title":"340.025 Direktori Ilmu Hukum"}]'::jsonb,
            1,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '340.524 - 340.529'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '340.524 - 340.529',
            'Hukum Tradisional di Lokasi Tertentu, Hukum Adat di Lokasi Tertentu',
            NULL,
            '340.524 - 340.529 Hukum Tradisional di Lokasi Tertentu, Hukum Adat di Lokasi Tertentu',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '340' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'number_range',
            'verified',
            'pending',
            TRUE,
            FALSE,
            '[{"type":"group_header","text":"Ilmu Hukum"},{"type":"note","text":"Tambahkan pada nomor dasar 340.52 notasi 4 - 9 dari Tabel 2 ."},{"type":"example","text":"Contoh: hukum tradisional di Sahara 340.566."}]'::jsonb,
            '[{"file":"Kelas 340-349.pdf","page":4,"raw_title":"340.524 - 340.529 Hukum Tradisional di Lokasi Tertentu, Hukum Adat di Lokasi Tertentu"}]'::jsonb,
            4,
            'Tambahkan pada nomor dasar 340.52 notasi 4 - 9 dari Tabel 2 .
Contoh: hukum tradisional di Sahara 340.566.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '341'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '341',
            'Hukum Negara-negara, Hukum Internasional',
            NULL,
            '341 Hukum Negara-negara, Hukum Internasional',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '340' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Hukum"},{"type":"note","text":"Traktat, konvensi, protokol masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 340-349.pdf","page":6,"raw_title":"341 Hukum Negara-negara, Hukum Internasional"}]'::jsonb,
            6,
            'Traktat, konvensi, protokol masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '342'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '342',
            'Hukum Tata Negara, Hukum Konstitusi dan Administratif',
            NULL,
            '342 Hukum Tata Negara, Hukum Konstitusi dan Administratif',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '340' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Hukum"},{"type":"note","text":"Karya komprehensif tentang hukum publik dan peraturan-peraturan publik masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 340-349.pdf","page":15,"raw_title":"342 Hukum Tata Negara, Hukum Konstitusi dan Administratif"}]'::jsonb,
            15,
            'Karya komprehensif tentang hukum publik dan peraturan-peraturan publik masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '343.011'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '343.011',
            'Hukum Veteran',
            NULL,
            '343.011 Hukum Veteran',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '343.01' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Hukum"},{"type":"note","text":"Berdasarkan instruksi DDC Edisi 23 Jadwal Volume 2 halaman 553 - 558: gunakan 343.598011 untuk hukum veteran di Indonesia."}]'::jsonb,
            '[{"file":"Kelas 340-349.pdf","page":20,"raw_title":"343.011 Hukum Veteran"}]'::jsonb,
            20,
            'Berdasarkan instruksi DDC Edisi 23 Jadwal Volume 2 halaman 553 - 558: gunakan 343.598011 untuk hukum veteran di Indonesia.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '343.032'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '343.032',
            'Hukum Moneter',
            NULL,
            '343.032 Hukum Moneter',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '343.03' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Hukum"},{"type":"note","text":"Berdasarkan instruksi DDC Edisi 23 Jadwal Volume 2 halaman 553 - 558: gunakan 343.598032 untuk hukum moneter dan undang-"},{"type":"note","text":"undang moneter di Indonesia."},{"type":"note","text":"Hukum Pajak, Hukum Perdagangan, Hukum Industri"}]'::jsonb,
            '[{"file":"Kelas 340-349.pdf","page":21,"raw_title":"343.032 Hukum Moneter"}]'::jsonb,
            21,
            'Berdasarkan instruksi DDC Edisi 23 Jadwal Volume 2 halaman 553 - 558: gunakan 343.598032 untuk hukum moneter dan undang-
undang moneter di Indonesia.
Hukum Pajak, Hukum Perdagangan, Hukum Industri'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '343.092'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '343.092',
            'Hukum Persediaan Air dan Sumber Daya',
            NULL,
            '343.092 Hukum Persediaan Air dan Sumber Daya',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '343.09' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Hukum"},{"type":"note","text":"Undang-undang persediaan air dan sumber daya masuk ke kelas ini."},{"type":"note","text":"Berdasarkan instruksi DDC Edisi 23 Jadwal Volume 2 halaman 553 - 558: gunakan 343.598092 untuk hukum persediaan air dan"},{"type":"note","text":"sumber daya dan undang-undang persediaan air dan sumber daya di Indonesia."}]'::jsonb,
            '[{"file":"Kelas 340-349.pdf","page":22,"raw_title":"343.092 Hukum Persediaan Air dan Sumber Daya"}]'::jsonb,
            22,
            'Undang-undang persediaan air dan sumber daya masuk ke kelas ini.
Berdasarkan instruksi DDC Edisi 23 Jadwal Volume 2 halaman 553 - 558: gunakan 343.598092 untuk hukum persediaan air dan
sumber daya dan undang-undang persediaan air dan sumber daya di Indonesia.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '343.093'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '343.093',
            'Hukum Transportasi, Regulasi Transportasi, Peraturan Transportasi',
            NULL,
            '343.093 Hukum Transportasi, Regulasi Transportasi, Peraturan Transportasi',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '343.09' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Hukum"},{"type":"note","text":"Undang-undang transportasi masuk ke kelas ini."},{"type":"note","text":"Berdasarkan instruksi DDC Edisi 23 Jadwal Volume 2 halaman 553 - 558: gunakan 343.598093 untuk hukum transportasi dan undang-"},{"type":"note","text":"undang transportasi di Indonesia."}]'::jsonb,
            '[{"file":"Kelas 340-349.pdf","page":22,"raw_title":"343.093 Hukum Transportasi, Regulasi Transportasi, Peraturan Transportasi"}]'::jsonb,
            22,
            'Undang-undang transportasi masuk ke kelas ini.
Berdasarkan instruksi DDC Edisi 23 Jadwal Volume 2 halaman 553 - 558: gunakan 343.598093 untuk hukum transportasi dan undang-
undang transportasi di Indonesia.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '343.094'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '343.094',
            'Hukum Transportasi Jalan Raya, Regulasi Transportasi Jalan Raya, Peraturan Transportasi Jalan Raya',
            NULL,
            '343.094 Hukum Transportasi Jalan Raya, Regulasi Transportasi Jalan Raya, Peraturan Transportasi Jalan Raya',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '343.09' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Hukum"},{"type":"note","text":"Undang-undang lalu lintas, undang-undang jalan raya masuk ke kelas ini."},{"type":"note","text":"Begitu juga surat izin mengemudi/SIM."},{"type":"note","text":"Berdasarkan instruksi DDC Edisi 23 Jadwal Volume 2 halaman 553 - 558: gunakan 343.598094 untuk hukum transportasi jalan raya"},{"type":"note","text":"dan undang-undang transportasi jalan raya, hukum lalu lintas dan undang-undang lalu lintas di indonesia."}]'::jsonb,
            '[{"file":"Kelas 340-349.pdf","page":22,"raw_title":"343.094 Hukum Transportasi Jalan Raya, Regulasi Transportasi Jalan Raya, Peraturan Transportasi Jalan Raya"}]'::jsonb,
            22,
            'Undang-undang lalu lintas, undang-undang jalan raya masuk ke kelas ini.
Begitu juga surat izin mengemudi/SIM.
Berdasarkan instruksi DDC Edisi 23 Jadwal Volume 2 halaman 553 - 558: gunakan 343.598094 untuk hukum transportasi jalan raya
dan undang-undang transportasi jalan raya, hukum lalu lintas dan undang-undang lalu lintas di indonesia.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '343.095'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '343.095',
            'Hukum Transportasi Kereta Api, Regulasi Transportasi Kereta Api, Peraturan Transportasi Kereta Api',
            NULL,
            '343.095 Hukum Transportasi Kereta Api, Regulasi Transportasi Kereta Api, Peraturan Transportasi Kereta Api',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '343.09' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Hukum"},{"type":"note","text":"Undang-undang perkeretaapian, undang-undang kereta api masuk ke kelas ini."},{"type":"note","text":"Berdasarkan instruksi DDC Edisi 23 Jadwal Volume 2 halaman 553 - 558: gunakan 343.598095 untuk hukum perkeretaapian dan"},{"type":"note","text":"undang-undang perkeretaapian di Indonesia."}]'::jsonb,
            '[{"file":"Kelas 340-349.pdf","page":23,"raw_title":"343.095 Hukum Transportasi Kereta Api, Regulasi Transportasi Kereta Api, Peraturan Transportasi Kereta Api"}]'::jsonb,
            23,
            'Undang-undang perkeretaapian, undang-undang kereta api masuk ke kelas ini.
Berdasarkan instruksi DDC Edisi 23 Jadwal Volume 2 halaman 553 - 558: gunakan 343.598095 untuk hukum perkeretaapian dan
undang-undang perkeretaapian di Indonesia.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '343.096'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '343.096',
            'Hukum Transportasi Laut, Regulasi Transportasi Laut, Peraturan Transportasi Laut',
            NULL,
            '343.096 Hukum Transportasi Laut, Regulasi Transportasi Laut, Peraturan Transportasi Laut',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '343.09' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Hukum"},{"type":"note","text":"Undang-undang kelautan, undang-undang maritim masuk ke kelas ini."},{"type":"note","text":"Berdasarkan instruksi DDC Edisi 23 Jadwal Volume 2 halaman 553 - 558: gunakan 343.598096 untuk hukum kelautan dan undang-"},{"type":"note","text":"undang kelautan di Indonesia."}]'::jsonb,
            '[{"file":"Kelas 340-349.pdf","page":23,"raw_title":"343.096 Hukum Transportasi Laut, Regulasi Transportasi Laut, Peraturan Transportasi Laut"}]'::jsonb,
            23,
            'Undang-undang kelautan, undang-undang maritim masuk ke kelas ini.
Berdasarkan instruksi DDC Edisi 23 Jadwal Volume 2 halaman 553 - 558: gunakan 343.598096 untuk hukum kelautan dan undang-
undang kelautan di Indonesia.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '343.097'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '343.097',
            'Hukum Transportasi Udara dan Angkasa, Regulasi Transportasi Udara dan Angkasa, Peraturan Transportasi Udara',
            NULL,
            '343.097 Hukum Transportasi Udara dan Angkasa, Regulasi Transportasi Udara dan Angkasa, Peraturan Transportasi Udara',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '343.09' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Hukum"},{"type":"note","text":"dan Angkasa"},{"type":"note","text":"Undang-undang penerbangan, undang-undang penerbangan luar angkasa masuk ke kelas ini."},{"type":"note","text":"Berdasarkan instruksi DDC Edisi 23 Jadwal Volume 2 halaman 553 - 558: gunakan 343.598097 untuk hukum penerbangan dan"},{"type":"note","text":"undang-undang penerbangan di Indonesia."}]'::jsonb,
            '[{"file":"Kelas 340-349.pdf","page":23,"raw_title":"343.097 Hukum Transportasi Udara dan Angkasa, Regulasi Transportasi Udara dan Angkasa, Peraturan Transportasi Udara"}]'::jsonb,
            23,
            'dan Angkasa
Undang-undang penerbangan, undang-undang penerbangan luar angkasa masuk ke kelas ini.
Berdasarkan instruksi DDC Edisi 23 Jadwal Volume 2 halaman 553 - 558: gunakan 343.598097 untuk hukum penerbangan dan
undang-undang penerbangan di Indonesia.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '343.098'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '343.098',
            'Hukum Transportasi Lokal, Regulasi Transportasi Lokal, Peraturan Transportasi Lokal',
            NULL,
            '343.098 Hukum Transportasi Lokal, Regulasi Transportasi Lokal, Peraturan Transportasi Lokal',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '343.09' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Hukum"},{"type":"note","text":"Undang-undang pejalan kaki masuk ke kelas ini."},{"type":"note","text":"Begitu juga undang-undang parkir, aturan jalur khusus sepeda."},{"type":"note","text":"Berdasarkan instruksi DDC Edisi 23 Jadwal Volume 2 halaman 553 - 558: gunakan 343.598098 untuk hukum transportasi lokal dan"},{"type":"note","text":"undang-undang transportasi di Indonesia."}]'::jsonb,
            '[{"file":"Kelas 340-349.pdf","page":23,"raw_title":"343.098 Hukum Transportasi Lokal, Regulasi Transportasi Lokal, Peraturan Transportasi Lokal"}]'::jsonb,
            23,
            'Undang-undang pejalan kaki masuk ke kelas ini.
Begitu juga undang-undang parkir, aturan jalur khusus sepeda.
Berdasarkan instruksi DDC Edisi 23 Jadwal Volume 2 halaman 553 - 558: gunakan 343.598098 untuk hukum transportasi lokal dan
undang-undang transportasi di Indonesia.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '343.099'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '343.099',
            'Hukum Komunikasi, Regulasi Komunikasi, Peraturan Komunikasi',
            NULL,
            '343.099 Hukum Komunikasi, Regulasi Komunikasi, Peraturan Komunikasi',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '343.09' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Hukum"},{"type":"note","text":"Undang-undang media massa masuk ke kelas ini."},{"type":"note","text":"Begitu juga undang-undang telekomunikasi, undang-undang informatika, undang-undang pers, undang-undang jurnalistik, undang-"},{"type":"note","text":"undang informasi dan transaksi elektronik."},{"type":"note","text":"Berdasarkan instruksi DDC Edisi 23 Jadwal Volume 2 halaman 553 - 558: gunakan 343.598099 untuk hukum komunikasi dan undang-"},{"type":"note","text":"undang komunikasi di Indonesia, hukum media massa di indonesia, undang-undang media massa di indonesia, undang-undang"},{"type":"note","text":"informasi dan transaksi elektronik di indonesia."}]'::jsonb,
            '[{"file":"Kelas 340-349.pdf","page":24,"raw_title":"343.099 Hukum Komunikasi, Regulasi Komunikasi, Peraturan Komunikasi"}]'::jsonb,
            24,
            'Undang-undang media massa masuk ke kelas ini.
Begitu juga undang-undang telekomunikasi, undang-undang informatika, undang-undang pers, undang-undang jurnalistik, undang-
undang informasi dan transaksi elektronik.
Berdasarkan instruksi DDC Edisi 23 Jadwal Volume 2 halaman 553 - 558: gunakan 343.598099 untuk hukum komunikasi dan undang-
undang komunikasi di Indonesia, hukum media massa di indonesia, undang-undang media massa di indonesia, undang-undang
informasi dan transaksi elektronik di indonesia.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '343.0122'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '343.0122',
            'Hukum Wajib Militer, Undang-Undang Wajib Militer',
            NULL,
            '343.0122 Hukum Wajib Militer, Undang-Undang Wajib Militer',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '343.01' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Hukum"},{"type":"note","text":"Berdasarkan instruksi DDC Edisi 23 Jadwal Volume 2 halaman 553 - 558: gunakan 343.5980122 untuk hukum wajib militer dan undang-"},{"type":"note","text":"undang wajib militer di Indonesia."}]'::jsonb,
            '[{"file":"Kelas 340-349.pdf","page":20,"raw_title":"343.0122 Hukum Wajib Militer, Undang-Undang Wajib Militer"}]'::jsonb,
            20,
            'Berdasarkan instruksi DDC Edisi 23 Jadwal Volume 2 halaman 553 - 558: gunakan 343.5980122 untuk hukum wajib militer dan undang-
undang wajib militer di Indonesia.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '344.022'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '344.022',
            'Hukum Asuransi Kesehatan dan Kecelakaan, Undang-Undang Asuransi Kesehatan dan Kecelakaan',
            NULL,
            '344.022 Hukum Asuransi Kesehatan dan Kecelakaan, Undang-Undang Asuransi Kesehatan dan Kecelakaan',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '344.02' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Hukum"},{"type":"note","text":"Berdasarkan instruksi DDC Edisi 23 Jadwal Volume 2 halaman 553 - 558: gunakan 344.598022 untuk hukum asuransi kesehatan dan"},{"type":"note","text":"kecelakaan dan undang-undang asuransi kesehatan dan kecelakaan di Indonesia."}]'::jsonb,
            '[{"file":"Kelas 340-349.pdf","page":26,"raw_title":"344.022 Hukum Asuransi Kesehatan dan Kecelakaan, Undang-Undang Asuransi Kesehatan dan Kecelakaan"}]'::jsonb,
            26,
            'Berdasarkan instruksi DDC Edisi 23 Jadwal Volume 2 halaman 553 - 558: gunakan 344.598022 untuk hukum asuransi kesehatan dan
kecelakaan dan undang-undang asuransi kesehatan dan kecelakaan di Indonesia.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '344.042'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '344.042',
            'Hukum Pengawasan Produksi',
            NULL,
            '344.042 Hukum Pengawasan Produksi',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '344.04' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Hukum"},{"type":"note","text":"Regulasi kontrol produksi makanan, obat-obatan, bahan kimia, kosmetika, dan zat adiktif masuk ke kelas ini."},{"type":"note","text":"Berdasarkan instruksi DDC Edisi 23 Jadwal Volume 2 halaman 553 - 558: gunakan 344.598042 untuk hukum pengawasan produksi dan"},{"type":"note","text":"undang-undang pengawasan produksi di Indonesia."}]'::jsonb,
            '[{"file":"Kelas 340-349.pdf","page":28,"raw_title":"344.042 Hukum Pengawasan Produksi"}]'::jsonb,
            28,
            'Regulasi kontrol produksi makanan, obat-obatan, bahan kimia, kosmetika, dan zat adiktif masuk ke kelas ini.
Berdasarkan instruksi DDC Edisi 23 Jadwal Volume 2 halaman 553 - 558: gunakan 344.598042 untuk hukum pengawasan produksi dan
undang-undang pengawasan produksi di Indonesia.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '344.043'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '344.043',
            'Hukum Pengawasan Penyakit',
            NULL,
            '344.043 Hukum Pengawasan Penyakit',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '344.04' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Hukum"},{"type":"note","text":"Regulasi dan peraturan tentang kontrol penyakit masuk ke kelas ini."},{"type":"note","text":"Berdasarkan instruksi DDC Edisi 23 Jadwal Volume 2 halaman 553 - 558: gunakan 344.598043 untuk hukum pengawasan penyakit dan"},{"type":"note","text":"undang-undang pengawasan penyakit di Indonesia."}]'::jsonb,
            '[{"file":"Kelas 340-349.pdf","page":28,"raw_title":"344.043 Hukum Pengawasan Penyakit"}]'::jsonb,
            28,
            'Regulasi dan peraturan tentang kontrol penyakit masuk ke kelas ini.
Berdasarkan instruksi DDC Edisi 23 Jadwal Volume 2 halaman 553 - 558: gunakan 344.598043 untuk hukum pengawasan penyakit dan
undang-undang pengawasan penyakit di Indonesia.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '344.046'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '344.046',
            'Hukum Perlindungan Lingkungan',
            NULL,
            '344.046 Hukum Perlindungan Lingkungan',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '344.04' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Hukum"},{"type":"note","text":"Regulasi dan peraturan perlindungan lingkungan masuk ke kelas ini."},{"type":"note","text":"Begitu juga regulasi pengaturan sampah, regulasi daur ulang, regulasi penanganan polusi, perlindungan tumbuhan, perlindungan"},{"type":"note","text":"tanaman."},{"type":"note","text":"Berdasarkan instruksi DDC Edisi 23 Jadwal Volume 2 halaman 553 - 558: gunakan 344.598046 untuk hukum perlindungan lingkungan"},{"type":"note","text":"dan undang-undang perlindungan lingkungan di Indonesia."}]'::jsonb,
            '[{"file":"Kelas 340-349.pdf","page":28,"raw_title":"344.046 Hukum Perlindungan Lingkungan"}]'::jsonb,
            28,
            'Regulasi dan peraturan perlindungan lingkungan masuk ke kelas ini.
Begitu juga regulasi pengaturan sampah, regulasi daur ulang, regulasi penanganan polusi, perlindungan tumbuhan, perlindungan
tanaman.
Berdasarkan instruksi DDC Edisi 23 Jadwal Volume 2 halaman 553 - 558: gunakan 344.598046 untuk hukum perlindungan lingkungan
dan undang-undang perlindungan lingkungan di Indonesia.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '344.048'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '344.048',
            'Hukum Pembatasan Populasi, Hukum Pengaturan Kelahiran',
            NULL,
            '344.048 Hukum Pembatasan Populasi, Hukum Pengaturan Kelahiran',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '344.04' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Hukum"},{"type":"note","text":"Regulasi dan peraturan keluarga berencana masuk ke kelas ini."},{"type":"note","text":"Berdasarkan instruksi DDC Edisi 23 Jadwal Volume 2 halaman 553 - 558: gunakan 344.598048 untuk hukum keluarga berencana dan"},{"type":"note","text":"undang-undang keluarga berencana di Indonesia."}]'::jsonb,
            '[{"file":"Kelas 340-349.pdf","page":29,"raw_title":"344.048 Hukum Pembatasan Populasi, Hukum Pengaturan Kelahiran"}]'::jsonb,
            29,
            'Regulasi dan peraturan keluarga berencana masuk ke kelas ini.
Berdasarkan instruksi DDC Edisi 23 Jadwal Volume 2 halaman 553 - 558: gunakan 344.598048 untuk hukum keluarga berencana dan
undang-undang keluarga berencana di Indonesia.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '344.049'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '344.049',
            'Hukum Perlindungan Hewan, Hukum Perlindungan Binatang, Hukum Perlindungan Satwa',
            NULL,
            '344.049 Hukum Perlindungan Hewan, Hukum Perlindungan Binatang, Hukum Perlindungan Satwa',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '344.04' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Hukum"},{"type":"note","text":"Regulasi dan peraturan perlindungan hewan masuk ke kelas ini."},{"type":"note","text":"Berdasarkan instruksi DDC Edisi 23 Jadwal Volume 2 halaman 553 - 558: gunakan 344.598049 untuk hukum perlindungan hewan dan"},{"type":"note","text":"undang-undang perlindungan hewan di Indonesia."}]'::jsonb,
            '[{"file":"Kelas 340-349.pdf","page":29,"raw_title":"344.049 Hukum Perlindungan Hewan, Hukum Perlindungan Binatang, Hukum Perlindungan Satwa"}]'::jsonb,
            29,
            'Regulasi dan peraturan perlindungan hewan masuk ke kelas ini.
Berdasarkan instruksi DDC Edisi 23 Jadwal Volume 2 halaman 553 - 558: gunakan 344.598049 untuk hukum perlindungan hewan dan
undang-undang perlindungan hewan di Indonesia.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '344.092'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '344.092',
            'Hukum Perpustakaan dan Kearsipan',
            NULL,
            '344.092 Hukum Perpustakaan dan Kearsipan',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '344.09' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Hukum"},{"type":"note","text":"Berdasarkan instruksi DDC Edisi 23 Jadwal Volume 2 halaman 553 - 558: gunakan 344.598092 untuk hukum perpustakaan dan"},{"type":"note","text":"kearsipan dan undang-undang perpustakaan dan kearsipan di Indonesia."}]'::jsonb,
            '[{"file":"Kelas 340-349.pdf","page":30,"raw_title":"344.092 Hukum Perpustakaan dan Kearsipan"}]'::jsonb,
            30,
            'Berdasarkan instruksi DDC Edisi 23 Jadwal Volume 2 halaman 553 - 558: gunakan 344.598092 untuk hukum perpustakaan dan
kearsipan dan undang-undang perpustakaan dan kearsipan di Indonesia.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '344.093'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '344.093',
            'Hukum Museum dan Galeri',
            NULL,
            '344.093 Hukum Museum dan Galeri',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '344.09' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Hukum"},{"type":"note","text":"Berdasarkan instruksi DDC Edisi 23 Jadwal Volume 2 halaman 553 - 558: gunakan 344.598093 untuk hukum museum dan galeri dan"},{"type":"note","text":"undang-undang museum dan galeri di Indonesia."}]'::jsonb,
            '[{"file":"Kelas 340-349.pdf","page":30,"raw_title":"344.093 Hukum Museum dan Galeri"}]'::jsonb,
            30,
            'Berdasarkan instruksi DDC Edisi 23 Jadwal Volume 2 halaman 553 - 558: gunakan 344.598093 untuk hukum museum dan galeri dan
undang-undang museum dan galeri di Indonesia.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '344.094'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '344.094',
            'Hukum Preservasi Benda Bersejarah',
            NULL,
            '344.094 Hukum Preservasi Benda Bersejarah',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '344.09' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Hukum"},{"type":"note","text":"Hukum dan undang-undang yang berkaitan dengan benda arkeologi dan barang antik, hukum monumen dan bangunan bersejarah"},{"type":"note","text":"masuk ke kelas ini."},{"type":"note","text":"Berdasarkan instruksi DDC Edisi 23 Jadwal Volume 2 halaman 553 - 558: gunakan 344.598094 untuk hukum preservasi benda"},{"type":"note","text":"bersejarah dan undang-undang preservasi benda bersejarah di Indonesia."}]'::jsonb,
            '[{"file":"Kelas 340-349.pdf","page":31,"raw_title":"344.094 Hukum Preservasi Benda Bersejarah"}]'::jsonb,
            31,
            'Hukum dan undang-undang yang berkaitan dengan benda arkeologi dan barang antik, hukum monumen dan bangunan bersejarah
masuk ke kelas ini.
Berdasarkan instruksi DDC Edisi 23 Jadwal Volume 2 halaman 553 - 558: gunakan 344.598094 untuk hukum preservasi benda
bersejarah dan undang-undang preservasi benda bersejarah di Indonesia.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '344.095'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '344.095',
            'Hukum Ilmu Pengetahuan dan Teknologi',
            NULL,
            '344.095 Hukum Ilmu Pengetahuan dan Teknologi',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '344.09' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Hukum"},{"type":"note","text":"Hukum yang berkaitan dengan astronomi dan luar angkasa, hukum fisika dan ilmu terapan, hukum kimia dan teknologi kimia, hukum"},{"type":"note","text":"geologi, hukum meteorologi, hukum oseanografi, hukum pertanian dan biologi masuk ke kelas ini."},{"type":"note","text":"Berdasarkan instruksi DDC Edisi 23 Jadwal Volume 2 halaman 553 - 558: gunakan 344.598095 untuk hukum ilmu pengetahuan dan"},{"type":"note","text":"teknologi dan undang-undang ilmu pengetahuan dan teknologi di Indonesia."}]'::jsonb,
            '[{"file":"Kelas 340-349.pdf","page":31,"raw_title":"344.095 Hukum Ilmu Pengetahuan dan Teknologi"}]'::jsonb,
            31,
            'Hukum yang berkaitan dengan astronomi dan luar angkasa, hukum fisika dan ilmu terapan, hukum kimia dan teknologi kimia, hukum
geologi, hukum meteorologi, hukum oseanografi, hukum pertanian dan biologi masuk ke kelas ini.
Berdasarkan instruksi DDC Edisi 23 Jadwal Volume 2 halaman 553 - 558: gunakan 344.598095 untuk hukum ilmu pengetahuan dan
teknologi dan undang-undang ilmu pengetahuan dan teknologi di Indonesia.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '344.096'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '344.096',
            'Hukum Agama',
            NULL,
            '344.096 Hukum Agama',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '344.09' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Hukum"},{"type":"note","text":"Berdasarkan instruksi DDC Edisi 23 Jadwal Volume 2 halaman 553 - 558: gunakan 344.598096 untuk hukum agama dan undang-"},{"type":"note","text":"undang agama di Indonesia."}]'::jsonb,
            '[{"file":"Kelas 340-349.pdf","page":31,"raw_title":"344.096 Hukum Agama"}]'::jsonb,
            31,
            'Berdasarkan instruksi DDC Edisi 23 Jadwal Volume 2 halaman 553 - 558: gunakan 344.598096 untuk hukum agama dan undang-
undang agama di Indonesia.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '344.097'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '344.097',
            'Hukum Seni dan Kesenian',
            NULL,
            '344.097 Hukum Seni dan Kesenian',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '344.09' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Hukum"},{"type":"note","text":"Berdasarkan instruksi DDC Edisi 23 Jadwal Volume 2 halaman 553 - 558: gunakan 344.598097 untuk hukum seni dan kesenian dan"},{"type":"note","text":"undang-undang seni dan kesenian di Indonesia."}]'::jsonb,
            '[{"file":"Kelas 340-349.pdf","page":31,"raw_title":"344.097 Hukum Seni dan Kesenian"}]'::jsonb,
            31,
            'Berdasarkan instruksi DDC Edisi 23 Jadwal Volume 2 halaman 553 - 558: gunakan 344.598097 untuk hukum seni dan kesenian dan
undang-undang seni dan kesenian di Indonesia.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '344.099'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '344.099',
            'Hukum Olahraga',
            NULL,
            '344.099 Hukum Olahraga',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '344.09' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Hukum"},{"type":"note","text":"Hukum dan undang-undang yang berkaitan dengan judi dan perjudian masuk ke kelas ini."},{"type":"note","text":"Berdasarkan instruksi DDC Edisi 23 Jadwal Volume 2 halaman 553 - 558: gunakan 344.598099 untuk hukum olahraga dan undang-"},{"type":"note","text":"undang olahraga di Indonesia."},{"type":"note","text":"Hukum Sosial di Wilayah Sosioekonomi dan Jurisdiksi dan Wilayah Tertentu"}]'::jsonb,
            '[{"file":"Kelas 340-349.pdf","page":32,"raw_title":"344.099 Hukum Olahraga"}]'::jsonb,
            32,
            'Hukum dan undang-undang yang berkaitan dengan judi dan perjudian masuk ke kelas ini.
Berdasarkan instruksi DDC Edisi 23 Jadwal Volume 2 halaman 553 - 558: gunakan 344.598099 untuk hukum olahraga dan undang-
undang olahraga di Indonesia.
Hukum Sosial di Wilayah Sosioekonomi dan Jurisdiksi dan Wilayah Tertentu'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '344.0327'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '344.0327',
            'Badan PBB untuk Perlindungan Anak-anak',
            NULL,
            '344.0327 Badan PBB untuk Perlindungan Anak-anak',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '344.03' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Hukum"}]'::jsonb,
            '[{"file":"Kelas 340-349.pdf","page":26,"raw_title":"344.0327 Badan PBB untuk Perlindungan Anak-anak"}]'::jsonb,
            26,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '344.0416'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '344.0416',
            'Hukum Farmasi',
            NULL,
            '344.0416 Hukum Farmasi',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '344.04' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Hukum"},{"type":"note","text":"Undang-undang penyalahgunaan narkotika dan obat-obatan terlarang masuk ke kelas ini."},{"type":"note","text":"Begitu juga undang-undang psikotropika."},{"type":"note","text":"Berdasarkan instruksi DDC Edisi 23 Jadwal Volume 2 halaman 553 - 558: gunakan 344.5980416 untuk hukum farmasi, undang-undang"},{"type":"note","text":"farmasi, hukum psikotropika, undang-undang psikotropika di indonesia."}]'::jsonb,
            '[{"file":"Kelas 340-349.pdf","page":27,"raw_title":"344.0416 Hukum Farmasi"}]'::jsonb,
            27,
            'Undang-undang penyalahgunaan narkotika dan obat-obatan terlarang masuk ke kelas ini.
Begitu juga undang-undang psikotropika.
Berdasarkan instruksi DDC Edisi 23 Jadwal Volume 2 halaman 553 - 558: gunakan 344.5980416 untuk hukum farmasi, undang-undang
farmasi, hukum psikotropika, undang-undang psikotropika di indonesia.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '344.0798'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '344.0798',
            'Diskriminasi dalam Hukum Pendidikan',
            NULL,
            '344.0798 Diskriminasi dalam Hukum Pendidikan',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '344.07' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Hukum"},{"type":"exclusion_note","text":"Jangan digunakan untuk diskriminasi dalam pendidikan; kelaskan di 370.8."}]'::jsonb,
            '[{"file":"Kelas 340-349.pdf","page":30,"raw_title":"344.0798 Diskriminasi dalam Hukum Pendidikan"}]'::jsonb,
            30,
            'Jangan digunakan untuk diskriminasi dalam pendidikan; kelaskan di 370.8.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '344.04192'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '344.04192',
            'Hukum Medis Aborsi',
            NULL,
            '344.04192 Hukum Medis Aborsi',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '344.04' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Hukum"},{"type":"note","text":"Regulasi dan peraturan tentang aborsi masuk ke kelas ini."},{"type":"note","text":"Berdasarkan instruksi DDC Edisi 23 Jadwal Volume 2 halaman 553 - 558: gunakan 344.59804192 untuk hukum aborsi dan undang-"},{"type":"note","text":"undang aborsi di Indonesia."}]'::jsonb,
            '[{"file":"Kelas 340-349.pdf","page":27,"raw_title":"344.04192 Hukum Medis Aborsi"}]'::jsonb,
            27,
            'Regulasi dan peraturan tentang aborsi masuk ke kelas ini.
Berdasarkan instruksi DDC Edisi 23 Jadwal Volume 2 halaman 553 - 558: gunakan 344.59804192 untuk hukum aborsi dan undang-
undang aborsi di Indonesia.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '344.04197'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '344.04197',
            'Hukum Euthanasia',
            NULL,
            '344.04197 Hukum Euthanasia',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '344.04' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Hukum"},{"type":"note","text":"Euthanasia: tindakan mematikan seseorang untuk meringankan penderitaan sekarat."},{"type":"note","text":"Berdasarkan instruksi DDC Edisi 23 Jadwal Volume 2 halaman 553 - 558: gunakan 344.59804197 untuk hukum euthnasia dan undang-"},{"type":"note","text":"undang euthanasia di Indonesia."}]'::jsonb,
            '[{"file":"Kelas 340-349.pdf","page":27,"raw_title":"344.04197 Hukum Euthanasia"}]'::jsonb,
            27,
            'Euthanasia: tindakan mematikan seseorang untuk meringankan penderitaan sekarat.
Berdasarkan instruksi DDC Edisi 23 Jadwal Volume 2 halaman 553 - 558: gunakan 344.59804197 untuk hukum euthnasia dan undang-
undang euthanasia di Indonesia.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '344.04461'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '344.04461',
            'Hukum Pengawasan Minuman Beralkohol',
            NULL,
            '344.04461 Hukum Pengawasan Minuman Beralkohol',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '344.04' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Hukum"},{"type":"note","text":"Regulasi dan peraturan peredaran minuman keras dan minuman beralkohol masuk ke kelas ini."},{"type":"note","text":"Berdasarkan instruksi DDC Edisi 23 Jadwal Volume 2 halaman 553 - 558: gunakan 344.59804461 untuk hukum pengawasan minuman"},{"type":"note","text":"keras dan undang-undang pengawasan minuman keras di Indonesia."}]'::jsonb,
            '[{"file":"Kelas 340-349.pdf","page":28,"raw_title":"344.04461 Hukum Pengawasan Minuman Beralkohol"}]'::jsonb,
            28,
            'Regulasi dan peraturan peredaran minuman keras dan minuman beralkohol masuk ke kelas ini.
Berdasarkan instruksi DDC Edisi 23 Jadwal Volume 2 halaman 553 - 558: gunakan 344.59804461 untuk hukum pengawasan minuman
keras dan undang-undang pengawasan minuman keras di Indonesia.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '340.11'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '340.11',
            'Topik Khusus tentang Filsafat dan Teori Ilmu Hukum',
            NULL,
            '340.11 Topik Khusus tentang Filsafat dan Teori Ilmu Hukum',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '340.1' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Hukum"},{"type":"note","text":"Asal-usul hukum, sumber-sumber hukum masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 340-349.pdf","page":3,"raw_title":"340.11 Topik Khusus tentang Filsafat dan Teori Ilmu Hukum"}]'::jsonb,
            3,
            'Asal-usul hukum, sumber-sumber hukum masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '340.51'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '340.51',
            'Hukum Masyarakat Tradisional, Hukum Tradisional, Hukum Adat',
            NULL,
            '340.51 Hukum Masyarakat Tradisional, Hukum Tradisional, Hukum Adat',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '340.5' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Hukum"},{"type":"note","text":"Etnologi jurisprudensi masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 340-349.pdf","page":4,"raw_title":"340.51 Hukum Masyarakat Tradisional, Hukum Tradisional, Hukum Adat"}]'::jsonb,
            4,
            'Etnologi jurisprudensi masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '340.53'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '340.53',
            'Hukum Purba, Hukum Primitif',
            NULL,
            '340.53 Hukum Purba, Hukum Primitif',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '340.5' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Hukum"}]'::jsonb,
            '[{"file":"Kelas 340-349.pdf","page":5,"raw_title":"340.53 Hukum Purba, Hukum Primitif"}]'::jsonb,
            5,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '340.54'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '340.54',
            'Hukum Romawi',
            NULL,
            '340.54 Hukum Romawi',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '340.5' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Hukum"},{"type":"note","text":"Hukum Bizantium masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 340-349.pdf","page":5,"raw_title":"340.54 Hukum Romawi"}]'::jsonb,
            5,
            'Hukum Bizantium masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '340.56'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '340.56',
            'Sistem Hukum Sipil',
            NULL,
            '340.56 Sistem Hukum Sipil',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '340.5' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Hukum"}]'::jsonb,
            '[{"file":"Kelas 340-349.pdf","page":5,"raw_title":"340.56 Sistem Hukum Sipil"}]'::jsonb,
            5,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '340.57'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '340.57',
            'Sistem Hukum Bersama',
            NULL,
            '340.57 Sistem Hukum Bersama',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '340.5' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Hukum"}]'::jsonb,
            '[{"file":"Kelas 340-349.pdf","page":5,"raw_title":"340.57 Sistem Hukum Bersama"}]'::jsonb,
            5,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '340.59'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '340.59',
            'Hukum Islam',
            NULL,
            '340.59 Hukum Islam',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '340.5' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Hukum"},{"type":"note","text":"Karya interdisipliner tentang hukum Islam masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 340-349.pdf","page":5,"raw_title":"340.59 Hukum Islam"}]'::jsonb,
            5,
            'Karya interdisipliner tentang hukum Islam masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '340.072'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '340.072',
            'Riset Penelitian Ilmu Hukum',
            NULL,
            '340.072 Riset Penelitian Ilmu Hukum',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '340.07' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Hukum"},{"type":"note","text":"Eksperimen ilmu hukum masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 340-349.pdf","page":2,"raw_title":"340.072 Riset Penelitian Ilmu Hukum"}]'::jsonb,
            2,
            'Eksperimen ilmu hukum masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '340.092'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '340.092',
            'Ahli Hukum, Advokat, Pengacara',
            NULL,
            '340.092 Ahli Hukum, Advokat, Pengacara',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '340.09' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Hukum"},{"type":"note","text":"Nomor opsional: 923.43 - 923.49 biografi ahli hukum."},{"type":"note","text":"Filsafat dan Teori Ilmu Hukum"}]'::jsonb,
            '[{"file":"Kelas 340-349.pdf","page":3,"raw_title":"340.092 Ahli Hukum, Advokat, Pengacara"}]'::jsonb,
            3,
            'Nomor opsional: 923.43 - 923.49 biografi ahli hukum.
Filsafat dan Teori Ilmu Hukum'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '340.52598'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '340.52598',
            'Hukum Tradisional di Indonesia, Hukum Adat di Indonesia',
            NULL,
            '340.52598 Hukum Tradisional di Indonesia, Hukum Adat di Indonesia',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '340.5' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Hukum"},{"type":"note","text":"Tambahkan pada nomor dasar 340.52 notasi dari Tabel 2 Perluasan Wilayah Indonesia untuk lokasi yang lebih rinci."},{"type":"example","text":"Contoh: hukum adat di Tana Toraja 340.525984731, hukum adat di Papua 340.525988."}]'::jsonb,
            '[{"file":"Kelas 340-349.pdf","page":4,"raw_title":"340.52598 Hukum Tradisional di Indonesia, Hukum Adat di Indonesia"}]'::jsonb,
            4,
            'Tambahkan pada nomor dasar 340.52 notasi dari Tabel 2 Perluasan Wilayah Indonesia untuk lokasi yang lebih rinci.
Contoh: hukum adat di Tana Toraja 340.525984731, hukum adat di Papua 340.525988.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '341.01'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '341.01',
            'Filsafat dan Teori Hukum Internasional',
            NULL,
            '341.01 Filsafat dan Teori Hukum Internasional',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '341' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Hukum"}]'::jsonb,
            '[{"file":"Kelas 340-349.pdf","page":6,"raw_title":"341.01 Filsafat dan Teori Hukum Internasional"}]'::jsonb,
            6,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '341.1'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '341.1',
            'Sumber Hukum Internasional',
            NULL,
            '341.1 Sumber Hukum Internasional',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '341' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Hukum"}]'::jsonb,
            '[{"file":"Kelas 340-349.pdf","page":8,"raw_title":"341.1 Sumber Hukum Internasional"}]'::jsonb,
            8,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '341.01 - 341.09'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '341.01 - 341.09',
            'Subdivisi Standar dari Hukum Internasional',
            NULL,
            '341.01 - 341.09 Subdivisi Standar dari Hukum Internasional',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '341' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'number_range',
            'verified',
            'pending',
            TRUE,
            FALSE,
            '[{"type":"group_header","text":"Ilmu Hukum"}]'::jsonb,
            '[{"file":"Kelas 340-349.pdf","page":6,"raw_title":"341.01 - 341.09 Subdivisi Standar dari Hukum Internasional"}]'::jsonb,
            6,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '341.2'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '341.2',
            'Komunitas Dunia',
            NULL,
            '341.2 Komunitas Dunia',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '341' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Hukum"}]'::jsonb,
            '[{"file":"Kelas 340-349.pdf","page":8,"raw_title":"341.2 Komunitas Dunia"}]'::jsonb,
            8,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '341.03'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '341.03',
            'Kamus Hukum Internasional, Ensiklopedia Hukum Internasional, Konkordans Hukum Internasional',
            NULL,
            '341.03 Kamus Hukum Internasional, Ensiklopedia Hukum Internasional, Konkordans Hukum Internasional',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '341' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Hukum"}]'::jsonb,
            '[{"file":"Kelas 340-349.pdf","page":7,"raw_title":"341.03 Kamus Hukum Internasional, Ensiklopedia Hukum Internasional, Konkordans Hukum Internasional"}]'::jsonb,
            7,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '341.3'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '341.3',
            'Hubungan Antarnegara',
            NULL,
            '341.3 Hubungan Antarnegara',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '341' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Hukum"}]'::jsonb,
            '[{"file":"Kelas 340-349.pdf","page":11,"raw_title":"341.3 Hubungan Antarnegara"}]'::jsonb,
            11,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '341.4'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '341.4',
            'Hubungan Jurisdiksi Antarnegara',
            NULL,
            '341.4 Hubungan Jurisdiksi Antarnegara',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '341' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Hukum"},{"type":"note","text":"Jurisdiksi wilayah hukum masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 340-349.pdf","page":11,"raw_title":"341.4 Hubungan Jurisdiksi Antarnegara"}]'::jsonb,
            11,
            'Jurisdiksi wilayah hukum masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '341.05'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '341.05',
            'Terbitan Berseri Hukum Internasional, Terbitan Berkala Hukum Internasional',
            NULL,
            '341.05 Terbitan Berseri Hukum Internasional, Terbitan Berkala Hukum Internasional',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '341' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Hukum"},{"type":"note","text":"Majalah hukum internasional, jurnal hukum internasional, buletin hukum internasional masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 340-349.pdf","page":7,"raw_title":"341.05 Terbitan Berseri Hukum Internasional, Terbitan Berkala Hukum Internasional"}]'::jsonb,
            7,
            'Majalah hukum internasional, jurnal hukum internasional, buletin hukum internasional masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '341.5'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '341.5',
            'Persengketaan dan Konflik Antarnegara',
            NULL,
            '341.5 Persengketaan dan Konflik Antarnegara',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '341' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Hukum"}]'::jsonb,
            '[{"file":"Kelas 340-349.pdf","page":12,"raw_title":"341.5 Persengketaan dan Konflik Antarnegara"}]'::jsonb,
            12,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '341.06'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '341.06',
            'Organisasi dan Manajemen Hukum Internasional',
            NULL,
            '341.06 Organisasi dan Manajemen Hukum Internasional',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '341' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Hukum"}]'::jsonb,
            '[{"file":"Kelas 340-349.pdf","page":7,"raw_title":"341.06 Organisasi dan Manajemen Hukum Internasional"}]'::jsonb,
            7,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '341.6'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '341.6',
            'Hukum Perang',
            NULL,
            '341.6 Hukum Perang',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '341' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Hukum"},{"type":"note","text":"Hukum perang internasional, penjahat perang, kejahatan perang masuk ke kelas ini."},{"type":"note","text":"Begitu juga ganti rugi perang, pampasan perang."}]'::jsonb,
            '[{"file":"Kelas 340-349.pdf","page":13,"raw_title":"341.6 Hukum Perang"}]'::jsonb,
            13,
            'Hukum perang internasional, penjahat perang, kejahatan perang masuk ke kelas ini.
Begitu juga ganti rugi perang, pampasan perang.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '341.07'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '341.07',
            'Pendidikan Hukum Internasional, Pelatihan Hukum Internasional',
            NULL,
            '341.07 Pendidikan Hukum Internasional, Pelatihan Hukum Internasional',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '341' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Hukum"}]'::jsonb,
            '[{"file":"Kelas 340-349.pdf","page":7,"raw_title":"341.07 Pendidikan Hukum Internasional, Pelatihan Hukum Internasional"}]'::jsonb,
            7,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '341.7'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '341.7',
            'Kerjasama Internasional',
            NULL,
            '341.7 Kerjasama Internasional',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '341' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Hukum"}]'::jsonb,
            '[{"file":"Kelas 340-349.pdf","page":15,"raw_title":"341.7 Kerjasama Internasional"}]'::jsonb,
            15,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '341.09'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '341.09',
            'Sejarah Hukum Internasional, Lokasi Geografis Tertentu Hukum Internasional',
            NULL,
            '341.09 Sejarah Hukum Internasional, Lokasi Geografis Tertentu Hukum Internasional',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '341' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Hukum"},{"type":"note","text":"Tambahkan notasi dari Tabel 2 atau Tabel 2 Perluasan Wilayah Indonesia apabila diperlukan."},{"type":"example","text":"Contoh: hukum internasional di Indonesia 341.09598, sejarah hukum internasional di indonesia 341.09598."},{"type":"note","text":"Sumber Hukum Internasional"}]'::jsonb,
            '[{"file":"Kelas 340-349.pdf","page":7,"raw_title":"341.09 Sejarah Hukum Internasional, Lokasi Geografis Tertentu Hukum Internasional"}]'::jsonb,
            7,
            'Tambahkan notasi dari Tabel 2 atau Tabel 2 Perluasan Wilayah Indonesia apabila diperlukan.
Contoh: hukum internasional di Indonesia 341.09598, sejarah hukum internasional di indonesia 341.09598.
Sumber Hukum Internasional'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '341.025'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '341.025',
            'Direktori Hukum Internasional',
            NULL,
            '341.025 Direktori Hukum Internasional',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '341' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Hukum"}]'::jsonb,
            '[{"file":"Kelas 340-349.pdf","page":6,"raw_title":"341.025 Direktori Hukum Internasional"}]'::jsonb,
            6,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '341.026'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '341.026',
            'Indeks Hukum Internasional, Kode Hukum Internasional, Kasus Hukum Internasional, Sitasi Hukum Internasional,',
            NULL,
            '341.026 Indeks Hukum Internasional, Kode Hukum Internasional, Kasus Hukum Internasional, Sitasi Hukum Internasional,',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '341' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Hukum"},{"type":"note","text":"Intisari Hukum Internasional, Konvensi Internasional, Protokol Hukum Internasional"}]'::jsonb,
            '[{"file":"Kelas 340-349.pdf","page":6,"raw_title":"341.026 Indeks Hukum Internasional, Kode Hukum Internasional, Kasus Hukum Internasional, Sitasi Hukum Internasional,"}]'::jsonb,
            6,
            'Intisari Hukum Internasional, Konvensi Internasional, Protokol Hukum Internasional'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '342.001'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '342.001',
            'Filsafat dan Teori Hukum Tata Negara',
            NULL,
            '342.001 Filsafat dan Teori Hukum Tata Negara',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '342' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Hukum"}]'::jsonb,
            '[{"file":"Kelas 340-349.pdf","page":16,"raw_title":"342.001 Filsafat dan Teori Hukum Tata Negara"}]'::jsonb,
            16,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '342.001 - 342.008'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '342.001 - 342.008',
            'Subdivisi Standar dari Hukum Tata Negara',
            NULL,
            '342.001 - 342.008 Subdivisi Standar dari Hukum Tata Negara',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '342' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'number_range',
            'verified',
            'pending',
            TRUE,
            FALSE,
            '[{"type":"group_header","text":"Ilmu Hukum"}]'::jsonb,
            '[{"file":"Kelas 340-349.pdf","page":15,"raw_title":"342.001 - 342.008 Subdivisi Standar dari Hukum Tata Negara"}]'::jsonb,
            15,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '342.02'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '342.02',
            'Undang-Undang Dasar',
            NULL,
            '342.02 Undang-Undang Dasar',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '342' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Hukum"},{"type":"note","text":"Konstitusi dasar, hukum dasar masuk ke kelas ini."},{"type":"exclusion_note","text":"Jangan digunakan untuk UUD 1945; kelaskan di 342.59802."}]'::jsonb,
            '[{"file":"Kelas 340-349.pdf","page":16,"raw_title":"342.02 Undang-Undang Dasar"}]'::jsonb,
            16,
            'Konstitusi dasar, hukum dasar masuk ke kelas ini.
Jangan digunakan untuk UUD 1945; kelaskan di 342.59802.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '342.003'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '342.003',
            'Kamus Hukum Tata Negara, Ensiklopedia Hukum Tata Negara, Konkordans Hukum Tata Negara',
            NULL,
            '342.003 Kamus Hukum Tata Negara, Ensiklopedia Hukum Tata Negara, Konkordans Hukum Tata Negara',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '342' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Hukum"}]'::jsonb,
            '[{"file":"Kelas 340-349.pdf","page":16,"raw_title":"342.003 Kamus Hukum Tata Negara, Ensiklopedia Hukum Tata Negara, Konkordans Hukum Tata Negara"}]'::jsonb,
            16,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '342.03'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '342.03',
            'Revisi Undang-Undang Dasar, Amandemen Undang-Undang Dasar',
            NULL,
            '342.03 Revisi Undang-Undang Dasar, Amandemen Undang-Undang Dasar',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '342' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Hukum"},{"type":"note","text":"Perubahan konstitusi masuk ke kelas ini."},{"type":"exclusion_note","text":"Jangan digunakan untuk amandemen UUD 1945; kelaskan di 342.59803."}]'::jsonb,
            '[{"file":"Kelas 340-349.pdf","page":17,"raw_title":"342.03 Revisi Undang-Undang Dasar, Amandemen Undang-Undang Dasar"}]'::jsonb,
            17,
            'Perubahan konstitusi masuk ke kelas ini.
Jangan digunakan untuk amandemen UUD 1945; kelaskan di 342.59803.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '342.3 - 342.9'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '342.3 - 342.9',
            'Konstitusi dan Hukum Tata Negara di Jurisdiksi dan Wilayah Tertentu',
            NULL,
            '342.3 - 342.9 Konstitusi dan Hukum Tata Negara di Jurisdiksi dan Wilayah Tertentu',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '342' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'number_range',
            'verified',
            'pending',
            TRUE,
            FALSE,
            '[{"type":"group_header","text":"Ilmu Hukum"},{"type":"note","text":"Tambahkan pada nomor dasar 342 notasi 3 - 9 dari Tabel 2 ."},{"type":"example","text":"Contoh: konstitusi dan hukum tata negara di Australia 342.94."}]'::jsonb,
            '[{"file":"Kelas 340-349.pdf","page":18,"raw_title":"342.3 - 342.9 Konstitusi dan Hukum Tata Negara di Jurisdiksi dan Wilayah Tertentu"}]'::jsonb,
            18,
            'Tambahkan pada nomor dasar 342 notasi 3 - 9 dari Tabel 2 .
Contoh: konstitusi dan hukum tata negara di Australia 342.94.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '342.04'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '342.04',
            'Undang-Undang Kekuasaan dan Fungsi Pemerintah',
            NULL,
            '342.04 Undang-Undang Kekuasaan dan Fungsi Pemerintah',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '342' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Hukum"}]'::jsonb,
            '[{"file":"Kelas 340-349.pdf","page":17,"raw_title":"342.04 Undang-Undang Kekuasaan dan Fungsi Pemerintah"}]'::jsonb,
            17,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '342.005'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '342.005',
            'Terbitan Berseri Hukum Tata Negara, Terbitan Berkala Hukum Tata Negara',
            NULL,
            '342.005 Terbitan Berseri Hukum Tata Negara, Terbitan Berkala Hukum Tata Negara',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '342' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Hukum"},{"type":"note","text":"Majalah hukum tata negara, jurnal hukum tata negara, buletin hukum tata negara masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 340-349.pdf","page":16,"raw_title":"342.005 Terbitan Berseri Hukum Tata Negara, Terbitan Berkala Hukum Tata Negara"}]'::jsonb,
            16,
            'Majalah hukum tata negara, jurnal hukum tata negara, buletin hukum tata negara masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '342.06'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '342.06',
            'Hukum Administratif, Hukum Tata Negara',
            NULL,
            '342.06 Hukum Administratif, Hukum Tata Negara',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '342' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Hukum"}]'::jsonb,
            '[{"file":"Kelas 340-349.pdf","page":17,"raw_title":"342.06 Hukum Administratif, Hukum Tata Negara"}]'::jsonb,
            17,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '342.007'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '342.007',
            'Pendidikan Hukum Tata Negara, Pelatihan Hukum Tata Negara',
            NULL,
            '342.007 Pendidikan Hukum Tata Negara, Pelatihan Hukum Tata Negara',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '342' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Hukum"}]'::jsonb,
            '[{"file":"Kelas 340-349.pdf","page":16,"raw_title":"342.007 Pendidikan Hukum Tata Negara, Pelatihan Hukum Tata Negara"}]'::jsonb,
            16,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '342.07'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '342.07',
            'Hukum Pemilihan Umum, Hukum Pemilu',
            NULL,
            '342.07 Hukum Pemilihan Umum, Hukum Pemilu',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '342' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Hukum"},{"type":"note","text":"Undang-undang pemilihan umum, undang-undang pemilu masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 340-349.pdf","page":17,"raw_title":"342.07 Hukum Pemilihan Umum, Hukum Pemilu"}]'::jsonb,
            17,
            'Undang-undang pemilihan umum, undang-undang pemilu masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '342.0025'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '342.0025',
            'Direktori Hukum Tata Negara',
            NULL,
            '342.0025 Direktori Hukum Tata Negara',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '342' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Hukum"}]'::jsonb,
            '[{"file":"Kelas 340-349.pdf","page":16,"raw_title":"342.0025 Direktori Hukum Tata Negara"}]'::jsonb,
            16,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '342.082'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '342.082',
            'Hukum Deportasi',
            NULL,
            '342.082 Hukum Deportasi',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '342' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Hukum"}]'::jsonb,
            '[{"file":"Kelas 340-349.pdf","page":18,"raw_title":"342.082 Hukum Deportasi"}]'::jsonb,
            18,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '342.083'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '342.083',
            'Hukum Kewarganegaraan, Hukum Suaka Politik',
            NULL,
            '342.083 Hukum Kewarganegaraan, Hukum Suaka Politik',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '342' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Hukum"}]'::jsonb,
            '[{"file":"Kelas 340-349.pdf","page":18,"raw_title":"342.083 Hukum Kewarganegaraan, Hukum Suaka Politik"}]'::jsonb,
            18,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '342.598'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '342.598',
            'Konstitusi di Indonesia, Hukum Tata Negara Indonesia',
            NULL,
            '342.598 Konstitusi di Indonesia, Hukum Tata Negara Indonesia',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '342' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Hukum"}]'::jsonb,
            '[{"file":"Kelas 340-349.pdf","page":18,"raw_title":"342.598 Konstitusi di Indonesia, Hukum Tata Negara Indonesia"}]'::jsonb,
            18,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '340.112'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '340.112',
            'Hukum dan Etika',
            NULL,
            '340.112 Hukum dan Etika',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '340.11' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Hukum"},{"type":"note","text":"Hak-hak sipil, hukum dan moralitas, hukum positif, hukum alam masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 340-349.pdf","page":3,"raw_title":"340.112 Hukum dan Etika"}]'::jsonb,
            3,
            'Hak-hak sipil, hukum dan moralitas, hukum positif, hukum alam masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '340.114'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '340.114',
            'Keadilan',
            NULL,
            '340.114 Keadilan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '340.11' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Hukum"},{"type":"note","text":"Keadilan dalam hukum masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 340-349.pdf","page":3,"raw_title":"340.114 Keadilan"}]'::jsonb,
            3,
            'Keadilan dalam hukum masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '340.115'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '340.115',
            'Hukum dan Masyarakat',
            NULL,
            '340.115 Hukum dan Masyarakat',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '340.11' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Hukum"},{"type":"note","text":"Sosiologi jurisprudensi masuk ke kelas ini."},{"type":"note","text":"Begitu juga hukum terdistribusi, pemasyarakatan hukum, hukum sosial."}]'::jsonb,
            '[{"file":"Kelas 340-349.pdf","page":3,"raw_title":"340.115 Hukum dan Masyarakat"}]'::jsonb,
            3,
            'Sosiologi jurisprudensi masuk ke kelas ini.
Begitu juga hukum terdistribusi, pemasyarakatan hukum, hukum sosial.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '341.21'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '341.21',
            'Pemerintahan Dunia',
            NULL,
            '341.21 Pemerintahan Dunia',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '341.2' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Hukum"},{"type":"note","text":"Karya interdisipliner tentang organisasi antarpemerintahan masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 340-349.pdf","page":8,"raw_title":"341.21 Pemerintahan Dunia"}]'::jsonb,
            8,
            'Karya interdisipliner tentang organisasi antarpemerintahan masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '341.22'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '341.22',
            'Liga Bangsa-Bangsa',
            NULL,
            '341.22 Liga Bangsa-Bangsa',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '341.2' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Hukum"},{"type":"exclusion_note","text":"Jangan digunakan untuk menajemen Liga Bangsa-Bangsa; kelaskan di 352.112."}]'::jsonb,
            '[{"file":"Kelas 340-349.pdf","page":8,"raw_title":"341.22 Liga Bangsa-Bangsa"}]'::jsonb,
            8,
            'Jangan digunakan untuk menajemen Liga Bangsa-Bangsa; kelaskan di 352.112.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '341.23'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '341.23',
            'Perserikatan Bangsa-Bangsa, PBB',
            NULL,
            '341.23 Perserikatan Bangsa-Bangsa, PBB',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '341.2' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Hukum"},{"type":"note","text":"Karya interdisipliner tentang Perserikatan Bangsa-Bangsa masuk ke kelas ini."},{"type":"exclusion_note","text":"Jangan digunakan untuk UNESCO; kelaskan di 001.0601."},{"type":"exclusion_note","text":"Jangan digunakan untuk UNICEF; kelaskan di 344.0327."}]'::jsonb,
            '[{"file":"Kelas 340-349.pdf","page":8,"raw_title":"341.23 Perserikatan Bangsa-Bangsa, PBB"}]'::jsonb,
            8,
            'Karya interdisipliner tentang Perserikatan Bangsa-Bangsa masuk ke kelas ini.
Jangan digunakan untuk UNESCO; kelaskan di 001.0601.
Jangan digunakan untuk UNICEF; kelaskan di 344.0327.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '341.24'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '341.24',
            'Organisasi Regional',
            NULL,
            '341.24 Organisasi Regional',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '341.2' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Hukum"}]'::jsonb,
            '[{"file":"Kelas 340-349.pdf","page":9,"raw_title":"341.24 Organisasi Regional"}]'::jsonb,
            9,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '341.26'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '341.26',
            'Negara-negara',
            NULL,
            '341.26 Negara-negara',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '341.2' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Hukum"},{"type":"note","text":"Pengakuan terhadap kemerdekaan suatu negara dan pemerintahan, penentuan nasib sendiri, liabilitas negara/tanggung jawab negara"},{"type":"note","text":"masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 340-349.pdf","page":10,"raw_title":"341.26 Negara-negara"}]'::jsonb,
            10,
            'Pengakuan terhadap kemerdekaan suatu negara dan pemerintahan, penentuan nasib sendiri, liabilitas negara/tanggung jawab negara
masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '341.33'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '341.33',
            'Hukum Diplomatik',
            NULL,
            '341.33 Hukum Diplomatik',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '341.3' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Hukum"}]'::jsonb,
            '[{"file":"Kelas 340-349.pdf","page":11,"raw_title":"341.33 Hukum Diplomatik"}]'::jsonb,
            11,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '341.35'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '341.35',
            'Hukum Konsular',
            NULL,
            '341.35 Hukum Konsular',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '341.3' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Hukum"},{"type":"note","text":"Hubungan konsular, konsul, konsulat masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 340-349.pdf","page":11,"raw_title":"341.35 Hukum Konsular"}]'::jsonb,
            11,
            'Hubungan konsular, konsul, konsulat masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '341.37'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '341.37',
            'Traktat, Pakta, Perjanjian',
            NULL,
            '341.37 Traktat, Pakta, Perjanjian',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '341.3' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Hukum"},{"type":"note","text":"Karya komprehensif tentang pakta perjanjian masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 340-349.pdf","page":11,"raw_title":"341.37 Traktat, Pakta, Perjanjian"}]'::jsonb,
            11,
            'Karya komprehensif tentang pakta perjanjian masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '341.42'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '341.42',
            'Wilayah Negara, Batas Negara',
            NULL,
            '341.42 Wilayah Negara, Batas Negara',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '341.4' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Hukum"}]'::jsonb,
            '[{"file":"Kelas 340-349.pdf","page":11,"raw_title":"341.42 Wilayah Negara, Batas Negara"}]'::jsonb,
            11,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '341.45'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '341.45',
            'Hukum Laut',
            NULL,
            '341.45 Hukum Laut',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '341.4' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Hukum"},{"type":"note","text":"Karya komprehensif tentang hukum laut dan teritorial laut masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 340-349.pdf","page":12,"raw_title":"341.45 Hukum Laut"}]'::jsonb,
            12,
            'Karya komprehensif tentang hukum laut dan teritorial laut masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '341.46'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '341.46',
            'Hukum Teritorial Udara',
            NULL,
            '341.46 Hukum Teritorial Udara',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '341.4' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Hukum"},{"type":"note","text":"Hukum teritorial angkasa masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 340-349.pdf","page":12,"raw_title":"341.46 Hukum Teritorial Udara"}]'::jsonb,
            12,
            'Hukum teritorial angkasa masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '341.48'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '341.48',
            'Hukum Hak Asasi Manusia, Hukum HAM',
            NULL,
            '341.48 Hukum Hak Asasi Manusia, Hukum HAM',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '341.4' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Hukum"}]'::jsonb,
            '[{"file":"Kelas 340-349.pdf","page":12,"raw_title":"341.48 Hukum Hak Asasi Manusia, Hukum HAM"}]'::jsonb,
            12,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '341.52'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '341.52',
            'Perjanjian Damai',
            NULL,
            '341.52 Perjanjian Damai',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '341.5' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Hukum"},{"type":"note","text":"Perjanjian damai internasional masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 340-349.pdf","page":12,"raw_title":"341.52 Perjanjian Damai"}]'::jsonb,
            12,
            'Perjanjian damai internasional masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '341.55'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '341.55',
            'Ajudikasi Internasional',
            NULL,
            '341.55 Ajudikasi Internasional',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '341.5' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Hukum"},{"type":"note","text":"Keputusan pengadilan internasional masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 340-349.pdf","page":13,"raw_title":"341.55 Ajudikasi Internasional"}]'::jsonb,
            13,
            'Keputusan pengadilan internasional masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '341.58'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '341.58',
            'Ultimatum',
            NULL,
            '341.58 Ultimatum',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '341.5' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Hukum"}]'::jsonb,
            '[{"file":"Kelas 340-349.pdf","page":13,"raw_title":"341.58 Ultimatum"}]'::jsonb,
            13,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '341.62'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '341.62',
            'Inisiasi Perang',
            NULL,
            '341.62 Inisiasi Perang',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '341.6' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Hukum"},{"type":"note","text":"Agresi masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 340-349.pdf","page":13,"raw_title":"341.62 Inisiasi Perang"}]'::jsonb,
            13,
            'Agresi masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '341.63'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '341.63',
            'Konduksi Perang',
            NULL,
            '341.63 Konduksi Perang',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '341.6' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Hukum"},{"type":"note","text":"Pampasan perang masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 340-349.pdf","page":14,"raw_title":"341.63 Konduksi Perang"}]'::jsonb,
            14,
            'Pampasan perang masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '341.64'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '341.64',
            'Netralitas dan Negara Netral',
            NULL,
            '341.64 Netralitas dan Negara Netral',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '341.6' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Hukum"}]'::jsonb,
            '[{"file":"Kelas 340-349.pdf","page":14,"raw_title":"341.64 Netralitas dan Negara Netral"}]'::jsonb,
            14,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '341.65'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '341.65',
            'Perlakuan terhadap Tawanan Perang, Perlakuan terhadap Tahanan Perang',
            NULL,
            '341.65 Perlakuan terhadap Tawanan Perang, Perlakuan terhadap Tahanan Perang',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '341.6' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Hukum"},{"type":"note","text":"Hukum penanganan terhadap tawanan perang masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 340-349.pdf","page":14,"raw_title":"341.65 Perlakuan terhadap Tawanan Perang, Perlakuan terhadap Tahanan Perang"}]'::jsonb,
            14,
            'Hukum penanganan terhadap tawanan perang masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '341.66'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '341.66',
            'Hukum Penghentian Perang, Hukum Penyelesaian Perang',
            NULL,
            '341.66 Hukum Penghentian Perang, Hukum Penyelesaian Perang',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '341.6' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Hukum"},{"type":"note","text":"Hukum okupasi masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 340-349.pdf","page":14,"raw_title":"341.66 Hukum Penghentian Perang, Hukum Penyelesaian Perang"}]'::jsonb,
            14,
            'Hukum okupasi masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '341.67'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '341.67',
            'Hukum Humanitarian',
            NULL,
            '341.67 Hukum Humanitarian',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '341.6' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Hukum"}]'::jsonb,
            '[{"file":"Kelas 340-349.pdf","page":14,"raw_title":"341.67 Hukum Humanitarian"}]'::jsonb,
            14,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '341.69'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '341.69',
            'Penjahat Perang, Kriminal Perang',
            NULL,
            '341.69 Penjahat Perang, Kriminal Perang',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '341.6' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Hukum"}]'::jsonb,
            '[{"file":"Kelas 340-349.pdf","page":14,"raw_title":"341.69 Penjahat Perang, Kriminal Perang"}]'::jsonb,
            14,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '341.072'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '341.072',
            'Riset Penelitian Hukum Internasional',
            NULL,
            '341.072 Riset Penelitian Hukum Internasional',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '341.07' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Hukum"},{"type":"note","text":"Eksperimen hukum internasional masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 340-349.pdf","page":7,"raw_title":"341.072 Riset Penelitian Hukum Internasional"}]'::jsonb,
            7,
            'Eksperimen hukum internasional masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '341.72'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '341.72',
            'Kerjasama Internasional di Bidang Militer',
            NULL,
            '341.72 Kerjasama Internasional di Bidang Militer',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '341.7' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Hukum"},{"type":"note","text":"Pertahanan dan keamanan internasional masuk ke kelas ini."},{"type":"note","text":"Begitu juga Organisasi Pertahanan Atlantik Utara/NATO."},{"type":"note","text":"Begitu juga Pakta Warsawa."}]'::jsonb,
            '[{"file":"Kelas 340-349.pdf","page":15,"raw_title":"341.72 Kerjasama Internasional di Bidang Militer"}]'::jsonb,
            15,
            'Pertahanan dan keamanan internasional masuk ke kelas ini.
Begitu juga Organisasi Pertahanan Atlantik Utara/NATO.
Begitu juga Pakta Warsawa.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '341.73'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '341.73',
            'Konferensi Perdamaian',
            NULL,
            '341.73 Konferensi Perdamaian',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '341.7' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Hukum"},{"type":"note","text":"Cabang-cabang Ilmu Hukum"}]'::jsonb,
            '[{"file":"Kelas 340-349.pdf","page":15,"raw_title":"341.73 Konferensi Perdamaian"}]'::jsonb,
            15,
            'Cabang-cabang Ilmu Hukum'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '341.231'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '341.231',
            'Fungsi dan Aktivitas Perserikatan Bangsa-Bangsa',
            NULL,
            '341.231 Fungsi dan Aktivitas Perserikatan Bangsa-Bangsa',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '341.23' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Hukum"}]'::jsonb,
            '[{"file":"Kelas 340-349.pdf","page":8,"raw_title":"341.231 Fungsi dan Aktivitas Perserikatan Bangsa-Bangsa"}]'::jsonb,
            8,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '341.232'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '341.232',
            'Organisasi Perserikatan Bangsa-Bangsa',
            NULL,
            '341.232 Organisasi Perserikatan Bangsa-Bangsa',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '341.23' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Hukum"},{"type":"note","text":"Kesekretariatan PBB, sekretaris jenderal PBB, keanggotaan PBB masuk ke kelas ini."},{"type":"note","text":"Begitu juga Dewan Keamanan PBB/DK PBB."}]'::jsonb,
            '[{"file":"Kelas 340-349.pdf","page":9,"raw_title":"341.232 Organisasi Perserikatan Bangsa-Bangsa"}]'::jsonb,
            9,
            'Kesekretariatan PBB, sekretaris jenderal PBB, keanggotaan PBB masuk ke kelas ini.
Begitu juga Dewan Keamanan PBB/DK PBB.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '341.242'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '341.242',
            'Organisasi Regional Eropa',
            NULL,
            '341.242 Organisasi Regional Eropa',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '341.24' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Hukum"}]'::jsonb,
            '[{"file":"Kelas 340-349.pdf","page":9,"raw_title":"341.242 Organisasi Regional Eropa"}]'::jsonb,
            9,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '341.243'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '341.243',
            'Organisasi Regional Negara-negara Atlantik',
            NULL,
            '341.243 Organisasi Regional Negara-negara Atlantik',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '341.24' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Hukum"}]'::jsonb,
            '[{"file":"Kelas 340-349.pdf","page":9,"raw_title":"341.243 Organisasi Regional Negara-negara Atlantik"}]'::jsonb,
            9,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '341.245'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '341.245',
            'Organisasi Regional Negara-negara Amerika',
            NULL,
            '341.245 Organisasi Regional Negara-negara Amerika',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '341.24' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Hukum"}]'::jsonb,
            '[{"file":"Kelas 340-349.pdf","page":9,"raw_title":"341.245 Organisasi Regional Negara-negara Amerika"}]'::jsonb,
            9,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '341.246'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '341.246',
            'Organisasi Regional Negara-negara Pasifik',
            NULL,
            '341.246 Organisasi Regional Negara-negara Pasifik',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '341.24' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Hukum"}]'::jsonb,
            '[{"file":"Kelas 340-349.pdf","page":10,"raw_title":"341.246 Organisasi Regional Negara-negara Pasifik"}]'::jsonb,
            10,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '341.247'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '341.247',
            'Organisasi Regional Negara-negara Asia',
            NULL,
            '341.247 Organisasi Regional Negara-negara Asia',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '341.24' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Hukum"}]'::jsonb,
            '[{"file":"Kelas 340-349.pdf","page":10,"raw_title":"341.247 Organisasi Regional Negara-negara Asia"}]'::jsonb,
            10,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '341.249'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '341.249',
            'Organisasi Regional Negara-negara Afrika',
            NULL,
            '341.249 Organisasi Regional Negara-negara Afrika',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '341.24' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Hukum"}]'::jsonb,
            '[{"file":"Kelas 340-349.pdf","page":10,"raw_title":"341.249 Organisasi Regional Negara-negara Afrika"}]'::jsonb,
            10,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '341.448'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '341.448',
            'Perairan Teritorial',
            NULL,
            '341.448 Perairan Teritorial',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '341.4' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Hukum"}]'::jsonb,
            '[{"file":"Kelas 340-349.pdf","page":11,"raw_title":"341.448 Perairan Teritorial"}]'::jsonb,
            11,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '341.522'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '341.522',
            'Badan Arbitrasi Internasional, Badan Arbitrase Internasional',
            NULL,
            '341.522 Badan Arbitrasi Internasional, Badan Arbitrase Internasional',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '341.52' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Hukum"}]'::jsonb,
            '[{"file":"Kelas 340-349.pdf","page":12,"raw_title":"341.522 Badan Arbitrasi Internasional, Badan Arbitrase Internasional"}]'::jsonb,
            12,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '341.552'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '341.552',
            'Pengadilan Internasional, Mahkamah Internasional',
            NULL,
            '341.552 Pengadilan Internasional, Mahkamah Internasional',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '341.55' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Hukum"},{"type":"exclusion_note","text":"Jangan digunakan untuk karya komprehensif tentang pengadilan; kelaskan di 347.01."}]'::jsonb,
            '[{"file":"Kelas 340-349.pdf","page":13,"raw_title":"341.552 Pengadilan Internasional, Mahkamah Internasional"}]'::jsonb,
            13,
            'Jangan digunakan untuk karya komprehensif tentang pengadilan; kelaskan di 347.01.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '341.582'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '341.582',
            'Sanksi Hukum Internasional, Sanksi Internasional',
            NULL,
            '341.582 Sanksi Hukum Internasional, Sanksi Internasional',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '341.58' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Hukum"},{"type":"note","text":"Boikot, embargo masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 340-349.pdf","page":13,"raw_title":"341.582 Sanksi Hukum Internasional, Sanksi Internasional"}]'::jsonb,
            13,
            'Boikot, embargo masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '341.2422'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '341.2422',
            'Uni Eropa',
            NULL,
            '341.2422 Uni Eropa',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '341.242' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Hukum"},{"type":"note","text":"Karya interdisipliner tentang Uni Eropa masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 340-349.pdf","page":9,"raw_title":"341.2422 Uni Eropa"}]'::jsonb,
            9,
            'Karya interdisipliner tentang Uni Eropa masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '341.2473'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '341.2473',
            'Perhimpunan Negara-negara Asia Tenggara',
            NULL,
            '341.2473 Perhimpunan Negara-negara Asia Tenggara',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '341.247' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Hukum"}]'::jsonb,
            '[{"file":"Kelas 340-349.pdf","page":10,"raw_title":"341.2473 Perhimpunan Negara-negara Asia Tenggara"}]'::jsonb,
            10,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '341.2477'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '341.2477',
            'Organisasi Regional Negara-negara Timur Tengah',
            NULL,
            '341.2477 Organisasi Regional Negara-negara Timur Tengah',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '341.247' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Hukum"},{"type":"note","text":"Liga Arab masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 340-349.pdf","page":10,"raw_title":"341.2477 Organisasi Regional Negara-negara Timur Tengah"}]'::jsonb,
            10,
            'Liga Arab masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '342.044'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '342.044',
            'Hukum Distribusi Pembagian Kekuasaan',
            NULL,
            '342.044 Hukum Distribusi Pembagian Kekuasaan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '342.04' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Hukum"}]'::jsonb,
            '[{"file":"Kelas 340-349.pdf","page":17,"raw_title":"342.044 Hukum Distribusi Pembagian Kekuasaan"}]'::jsonb,
            17,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '342.0072'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '342.0072',
            'Riset Penelitian Hukum Tata Negara',
            NULL,
            '342.0072 Riset Penelitian Hukum Tata Negara',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '342.007' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Hukum"},{"type":"note","text":"Undang-Undang Dasar"}]'::jsonb,
            '[{"file":"Kelas 340-349.pdf","page":16,"raw_title":"342.0072 Riset Penelitian Hukum Tata Negara"}]'::jsonb,
            16,
            'Undang-Undang Dasar'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '342.0667'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '342.0667',
            'Ombudsmen Hukum',
            NULL,
            '342.0667 Ombudsmen Hukum',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '342.06' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Hukum"}]'::jsonb,
            '[{"file":"Kelas 340-349.pdf","page":17,"raw_title":"342.0667 Ombudsmen Hukum"}]'::jsonb,
            17,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '342.59802'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '342.59802',
            'Undang-Undang Dasar Republik Indonesia, UUD 1945, UUD ''45',
            NULL,
            '342.59802 Undang-Undang Dasar Republik Indonesia, UUD 1945, UUD ''45',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '342.598' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Hukum"},{"type":"note","text":"Pembukaan, batang tubuh dan penjelasan UUD 1945 masuk ke kelas ini."},{"type":"note","text":"Begitu juga Piagam Jakarta."}]'::jsonb,
            '[{"file":"Kelas 340-349.pdf","page":18,"raw_title":"342.59802 Undang-Undang Dasar Republik Indonesia, UUD 1945, UUD ''45"}]'::jsonb,
            18,
            'Pembukaan, batang tubuh dan penjelasan UUD 1945 masuk ke kelas ini.
Begitu juga Piagam Jakarta.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '342.59803'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '342.59803',
            'Amandemen Undang-Undang Dasar Republik Indonesia',
            NULL,
            '342.59803 Amandemen Undang-Undang Dasar Republik Indonesia',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '342.598' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Hukum"},{"type":"note","text":"UUD 1945 dan amandemen masuk ke kelas ini."},{"type":"note","text":"Hukum Militer, Hukum Pertahanan, Hukum Veteran, Hukum Kepemilikan Umum, Hukum Keuangan Negara, Hukum Pajak,"},{"type":"note","text":"Hukum Perdagangan, Hukum Industri"}]'::jsonb,
            '[{"file":"Kelas 340-349.pdf","page":18,"raw_title":"342.59803 Amandemen Undang-Undang Dasar Republik Indonesia"}]'::jsonb,
            18,
            'UUD 1945 dan amandemen masuk ke kelas ini.
Hukum Militer, Hukum Pertahanan, Hukum Veteran, Hukum Kepemilikan Umum, Hukum Keuangan Negara, Hukum Pajak,
Hukum Perdagangan, Hukum Industri'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    RAISE NOTICE 'DDC 340–344 (Hukum Internasional, Tata Negara & Perdata) Selesai: % baru dimasukkan, % dilewati.', v_inserted_count, v_skipped_count;
END $$;
