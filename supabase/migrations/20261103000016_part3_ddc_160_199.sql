-- ====================================================================
-- Maktabah Elektronik — Bagian 3 (DDC 160-199)
-- Total Entri: 133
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

    -- 3. Impor Baris demi Baris Sesuai Tingkat Hierarki
    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '160'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '160',
            'Filosofi Logika, Logika, Ilmu tentang Pemikiran, Akal',
            NULL,
            '160 Filosofi Logika, Logika, Ilmu tentang Pemikiran, Akal',
            2,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '100' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Filosofi Logika, Logika, Ilmu tentang Pemikiran"},{"type":"note","text":"Negasi, pertanyaan, pernyataan, tabel kebenaran, pertimbangan masuk ke kelas ini."}]'::jsonb,
            '[{"pdf_file":"Kelas 160-169.pdf","pdf_page":1,"raw_title":"160 Filosofi Logika, Logika, Ilmu tentang Pemikiran, Akal"}]'::jsonb,
            1,
            'Negasi, pertanyaan, pernyataan, tabel kebenaran, pertimbangan masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '170'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '170',
            'Etika, Filsafat Moral, Etika Sosial',
            NULL,
            '170 Etika, Filsafat Moral, Etika Sosial',
            2,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '100' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Etika, Filsafat Moral"},{"type":"note","text":"Baik dan buruk, kewajiban, karya interdisipliner tentang etika sosial masuk ke kelas ini."}]'::jsonb,
            '[{"pdf_file":"Kelas 170-179.pdf","pdf_page":1,"raw_title":"170 Etika, Filsafat Moral, Etika Sosial"}]'::jsonb,
            1,
            'Baik dan buruk, kewajiban, karya interdisipliner tentang etika sosial masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '180'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '180',
            'Filsafat Zaman Kuno, Filsafat Kuno, Filsafat Purba',
            NULL,
            '180 Filsafat Zaman Kuno, Filsafat Kuno, Filsafat Purba',
            2,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '100' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Filsafat Zaman Kuno, Filsafat Abad Pertengahan, dan Filsafat Timur"},{"type":"note","text":"Karya komprehensif tentang filsafat Barat kuno masuk ke kelas ini."},{"type":"exclusion_note","text":"Jangan digunakan untuk filsafat Timur; kelaskan di 181."},{"type":"exclusion_note","text":"Jangan digunakan untuk filsafat Abad Pertengahan; kelaskan di 189."}]'::jsonb,
            '[{"pdf_file":"Kelas 180-189.pdf","pdf_page":1,"raw_title":"180 Filsafat Zaman Kuno, Filsafat Kuno, Filsafat Purba"}]'::jsonb,
            1,
            'Karya komprehensif tentang filsafat Barat kuno masuk ke kelas ini.
Jangan digunakan untuk filsafat Timur; kelaskan di 181.
Jangan digunakan untuk filsafat Abad Pertengahan; kelaskan di 189.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '190'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '190',
            'Filsafat Barat Modern',
            NULL,
            '190 Filsafat Barat Modern',
            2,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '100' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Filsafat Barat Modern dan Selain Filsafat Timur"},{"type":"note","text":"Karya komprehensif tentang filsafat Kristen, filsafat modern, filsafat Barat dan filsafat Eropa masuk ke kelas ini."},{"type":"exclusion_note","text":"Jangan digunakan untuk filsafat masa-masa awal Kristen; kelaskan di 189."}]'::jsonb,
            '[{"pdf_file":"Kelas 190-199.pdf","pdf_page":1,"raw_title":"190 Filsafat Barat Modern"}]'::jsonb,
            1,
            'Karya komprehensif tentang filsafat Kristen, filsafat modern, filsafat Barat dan filsafat Eropa masuk ke kelas ini.
Jangan digunakan untuk filsafat masa-masa awal Kristen; kelaskan di 189.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '160.11'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '160.11',
            'Sistem Logika',
            NULL,
            '160.11 Sistem Logika',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '160' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Filosofi Logika, Logika, Ilmu tentang Pemikiran"}]'::jsonb,
            '[{"pdf_file":"Kelas 160-169.pdf","pdf_page":1,"raw_title":"160.11 Sistem Logika"}]'::jsonb,
            1,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '161'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '161',
            'Induksi',
            NULL,
            '161 Induksi',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '160' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Filosofi Logika, Logika, Ilmu tentang Pemikiran"}]'::jsonb,
            '[{"pdf_file":"Kelas 160-169.pdf","pdf_page":1,"raw_title":"161 Induksi"}]'::jsonb,
            1,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '162'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '162',
            'Deduksi',
            NULL,
            '162 Deduksi',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '160' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Filosofi Logika, Logika, Ilmu tentang Pemikiran"}]'::jsonb,
            '[{"pdf_file":"Kelas 160-169.pdf","pdf_page":1,"raw_title":"162 Deduksi"}]'::jsonb,
            1,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '163'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '163',
            'Tidak digunakan',
            NULL,
            '163 Tidak digunakan',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '160' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'deprecated',
            'pending',
            TRUE,
            FALSE,
            '[{"type":"group_header","text":"Filosofi Logika, Logika, Ilmu tentang Pemikiran"}]'::jsonb,
            '[{"pdf_file":"Kelas 160-169.pdf","pdf_page":1,"raw_title":"163 Tidak digunakan"}]'::jsonb,
            1,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '164'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '164',
            'Tidak digunakan',
            NULL,
            '164 Tidak digunakan',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '160' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'deprecated',
            'pending',
            TRUE,
            FALSE,
            '[{"type":"group_header","text":"Filosofi Logika, Logika, Ilmu tentang Pemikiran"}]'::jsonb,
            '[{"pdf_file":"Kelas 160-169.pdf","pdf_page":1,"raw_title":"164 Tidak digunakan"}]'::jsonb,
            1,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '165'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '165',
            'Kekeliruan dan Sumber Kesalahan',
            NULL,
            '165 Kekeliruan dan Sumber Kesalahan',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '160' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Filosofi Logika, Logika, Ilmu tentang Pemikiran"},{"type":"note","text":"Kontradiksi, paradoks masuk ke kelas ini."}]'::jsonb,
            '[{"pdf_file":"Kelas 160-169.pdf","pdf_page":1,"raw_title":"165 Kekeliruan dan Sumber Kesalahan"}]'::jsonb,
            1,
            'Kontradiksi, paradoks masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '166'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '166',
            'Silogisme',
            NULL,
            '166 Silogisme',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '160' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Filosofi Logika, Logika, Ilmu tentang Pemikiran"},{"type":"note","text":"Silogisme: suatu proses penarikan kesimpulan secara deduktif. Silogisme disusun dari dua proposisi (pernyataan) dan sebuah konklusi"},{"type":"note","text":"(kesimpulan)."}]'::jsonb,
            '[{"pdf_file":"Kelas 160-169.pdf","pdf_page":2,"raw_title":"166 Silogisme"}]'::jsonb,
            2,
            'Silogisme: suatu proses penarikan kesimpulan secara deduktif. Silogisme disusun dari dua proposisi (pernyataan) dan sebuah konklusi
(kesimpulan).'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '167'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '167',
            'Hipotesis, Hipotesa',
            NULL,
            '167 Hipotesis, Hipotesa',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '160' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Filosofi Logika, Logika, Ilmu tentang Pemikiran"}]'::jsonb,
            '[{"pdf_file":"Kelas 160-169.pdf","pdf_page":2,"raw_title":"167 Hipotesis, Hipotesa"}]'::jsonb,
            2,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '168'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '168',
            'Argumen dan Persuasi',
            NULL,
            '168 Argumen dan Persuasi',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '160' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Filosofi Logika, Logika, Ilmu tentang Pemikiran"}]'::jsonb,
            '[{"pdf_file":"Kelas 160-169.pdf","pdf_page":2,"raw_title":"168 Argumen dan Persuasi"}]'::jsonb,
            2,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '169'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '169',
            'Analogi, Persamaan, Kias',
            NULL,
            '169 Analogi, Persamaan, Kias',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '160' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Filosofi Logika, Logika, Ilmu tentang Pemikiran"}]'::jsonb,
            '[{"pdf_file":"Kelas 160-169.pdf","pdf_page":2,"raw_title":"169 Analogi, Persamaan, Kias"}]'::jsonb,
            2,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '170.1'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '170.1',
            'Filsafat dan Teori Etika',
            NULL,
            '170.1 Filsafat dan Teori Etika',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '170' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Etika, Filsafat Moral"}]'::jsonb,
            '[{"pdf_file":"Kelas 170-179.pdf","pdf_page":1,"raw_title":"170.1 Filsafat dan Teori Etika"}]'::jsonb,
            1,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '170.1 - 170.9'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '170.1 - 170.9',
            'Subdivisi Standar dari Etika',
            NULL,
            '170.1 - 170.9 Subdivisi Standar dari Etika',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '170' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'number_range',
            'pending_human_verification',
            'pending',
            TRUE,
            FALSE,
            '[{"type":"group_header","text":"Etika, Filsafat Moral"}]'::jsonb,
            '[{"pdf_file":"Kelas 170-179.pdf","pdf_page":1,"raw_title":"170.1 - 170.9 Subdivisi Standar dari Etika"}]'::jsonb,
            1,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '170.3'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '170.3',
            'Kamus Etika, Ensiklopedia Etika, Konkordans Etika',
            NULL,
            '170.3 Kamus Etika, Ensiklopedia Etika, Konkordans Etika',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '170' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Etika, Filsafat Moral"}]'::jsonb,
            '[{"pdf_file":"Kelas 170-179.pdf","pdf_page":1,"raw_title":"170.3 Kamus Etika, Ensiklopedia Etika, Konkordans Etika"}]'::jsonb,
            1,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '170.5'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '170.5',
            'Terbitan Berseri Etika dan Filsafat Moral, Terbitan Berkala Etika dan Filsafat Moral',
            NULL,
            '170.5 Terbitan Berseri Etika dan Filsafat Moral, Terbitan Berkala Etika dan Filsafat Moral',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '170' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Etika, Filsafat Moral"},{"type":"note","text":"Majalah etika, jurnal etika, buletin etika masuk ke kelas ini."},{"type":"note","text":"Begitu juga majalah filsafat moral, jurnal filsafat moral, buletin filsafat moral."}]'::jsonb,
            '[{"pdf_file":"Kelas 170-179.pdf","pdf_page":1,"raw_title":"170.5 Terbitan Berseri Etika dan Filsafat Moral, Terbitan Berkala Etika dan Filsafat Moral"}]'::jsonb,
            1,
            'Majalah etika, jurnal etika, buletin etika masuk ke kelas ini.
Begitu juga majalah filsafat moral, jurnal filsafat moral, buletin filsafat moral.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '170.7'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '170.7',
            'Pendidikan Etika, Pendidikan Filsafat Moral, Pendidikan Budi Pekerti',
            NULL,
            '170.7 Pendidikan Etika, Pendidikan Filsafat Moral, Pendidikan Budi Pekerti',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '170' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Etika, Filsafat Moral"},{"type":"note","text":"Pelatihan etika, pelatihan filsafat moral, pelatihan budi pekerti masuk ke kelas ini."}]'::jsonb,
            '[{"pdf_file":"Kelas 170-179.pdf","pdf_page":1,"raw_title":"170.7 Pendidikan Etika, Pendidikan Filsafat Moral, Pendidikan Budi Pekerti"}]'::jsonb,
            1,
            'Pelatihan etika, pelatihan filsafat moral, pelatihan budi pekerti masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '170.9'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '170.9',
            'Sejarah Etika, Sejarah Filsafat Moral, Lokasi Geografis Tertentu Etika, Lokasi Geografis Tertentu Filsafat Moral',
            NULL,
            '170.9 Sejarah Etika, Sejarah Filsafat Moral, Lokasi Geografis Tertentu Etika, Lokasi Geografis Tertentu Filsafat Moral',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '170' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Etika, Filsafat Moral"},{"type":"note","text":"Tambahkan notasi dari Tabel 2 apabila diperlukan."},{"type":"example","text":"Contoh: etika dan filsafat moral di India 170.954."}]'::jsonb,
            '[{"pdf_file":"Kelas 170-179.pdf","pdf_page":2,"raw_title":"170.9 Sejarah Etika, Sejarah Filsafat Moral, Lokasi Geografis Tertentu Etika, Lokasi Geografis Tertentu Filsafat Moral"}]'::jsonb,
            2,
            'Tambahkan notasi dari Tabel 2 apabila diperlukan.
Contoh: etika dan filsafat moral di India 170.954.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '170.42'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '170.42',
            'Metaetika',
            NULL,
            '170.42 Metaetika',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '170' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Etika, Filsafat Moral"},{"type":"note","text":"Karya komprehensif tentang moral realisme, moral anti-realisme masuk ke kelas ini."}]'::jsonb,
            '[{"pdf_file":"Kelas 170-179.pdf","pdf_page":1,"raw_title":"170.42 Metaetika"}]'::jsonb,
            1,
            'Karya komprehensif tentang moral realisme, moral anti-realisme masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '170.44'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '170.44',
            'Etika Normatif',
            NULL,
            '170.44 Etika Normatif',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '170' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Etika, Filsafat Moral"}]'::jsonb,
            '[{"pdf_file":"Kelas 170-179.pdf","pdf_page":1,"raw_title":"170.44 Etika Normatif"}]'::jsonb,
            1,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '171'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '171',
            'Sistem Etika',
            NULL,
            '171 Sistem Etika',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '170' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Etika, Filsafat Moral"}]'::jsonb,
            '[{"pdf_file":"Kelas 170-179.pdf","pdf_page":2,"raw_title":"171 Sistem Etika"}]'::jsonb,
            2,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '172'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '172',
            'Etika Politik',
            NULL,
            '172 Etika Politik',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '170' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Etika, Filsafat Moral"},{"type":"note","text":"Kode etik politik masuk ke kelas ini."}]'::jsonb,
            '[{"pdf_file":"Kelas 170-179.pdf","pdf_page":3,"raw_title":"172 Etika Politik"}]'::jsonb,
            3,
            'Kode etik politik masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '173'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '173',
            'Etika Hubungan Keluarga',
            NULL,
            '173 Etika Hubungan Keluarga',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '170' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Etika, Filsafat Moral"},{"type":"note","text":"Etika pernikahan, etika perkawinan, etika perceraian, etika hubungan orangtua dan anak masuk ke kelas ini."},{"type":"note","text":"Etika Profesi"}]'::jsonb,
            '[{"pdf_file":"Kelas 170-179.pdf","pdf_page":3,"raw_title":"173 Etika Hubungan Keluarga"}]'::jsonb,
            3,
            'Etika pernikahan, etika perkawinan, etika perceraian, etika hubungan orangtua dan anak masuk ke kelas ini.
Etika Profesi'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '174'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '174',
            'Etika Jabatan, Etika Profesi',
            NULL,
            '174 Etika Jabatan, Etika Profesi',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '170' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Etika, Filsafat Moral"}]'::jsonb,
            '[{"pdf_file":"Kelas 170-179.pdf","pdf_page":4,"raw_title":"174 Etika Jabatan, Etika Profesi"}]'::jsonb,
            4,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '175'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '175',
            'Etika Rekreasi, Etika Olahraga, Etika Pertandingan, Etika Penampilan, Etika Komunikasi',
            NULL,
            '175 Etika Rekreasi, Etika Olahraga, Etika Pertandingan, Etika Penampilan, Etika Komunikasi',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '170' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Etika, Filsafat Moral"}]'::jsonb,
            '[{"pdf_file":"Kelas 170-179.pdf","pdf_page":4,"raw_title":"175 Etika Rekreasi, Etika Olahraga, Etika Pertandingan, Etika Penampilan, Etika Komunikasi"}]'::jsonb,
            4,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '176'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '176',
            'Etika Seks, Etika Seksual, dan Etika Reproduksi',
            NULL,
            '176 Etika Seks, Etika Seksual, dan Etika Reproduksi',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '170' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Etika, Filsafat Moral"}]'::jsonb,
            '[{"pdf_file":"Kelas 170-179.pdf","pdf_page":4,"raw_title":"176 Etika Seks, Etika Seksual, dan Etika Reproduksi"}]'::jsonb,
            4,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '177'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '177',
            'Etika dalam Hubungan Sosial Pergaulan',
            NULL,
            '177 Etika dalam Hubungan Sosial Pergaulan',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '170' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Etika, Filsafat Moral"}]'::jsonb,
            '[{"pdf_file":"Kelas 170-179.pdf","pdf_page":4,"raw_title":"177 Etika dalam Hubungan Sosial Pergaulan"}]'::jsonb,
            4,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '178'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '178',
            'Etika Konsumsi',
            NULL,
            '178 Etika Konsumsi',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '170' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Etika, Filsafat Moral"},{"type":"note","text":"Pantangan, kerakusan, keserakahan masuk ke kelas ini."}]'::jsonb,
            '[{"pdf_file":"Kelas 170-179.pdf","pdf_page":5,"raw_title":"178 Etika Konsumsi"}]'::jsonb,
            5,
            'Pantangan, kerakusan, keserakahan masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '179'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '179',
            'Norma Etika Lainnya',
            NULL,
            '179 Norma Etika Lainnya',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '170' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Etika, Filsafat Moral"},{"type":"note","text":"Kesombongan, iri hati, kebencian, keberanian, kebajikan, kekejaman, harga diri, kebanggaan masuk ke kelas ini."}]'::jsonb,
            '[{"pdf_file":"Kelas 170-179.pdf","pdf_page":5,"raw_title":"179 Norma Etika Lainnya"}]'::jsonb,
            5,
            'Kesombongan, iri hati, kebencian, keberanian, kebajikan, kekejaman, harga diri, kebanggaan masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '180.1 - 180.9'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '180.1 - 180.9',
            'Subdivisi Standar dari Filsafat Zaman Kuno',
            NULL,
            '180.1 - 180.9 Subdivisi Standar dari Filsafat Zaman Kuno',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '180' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'number_range',
            'pending_human_verification',
            'pending',
            TRUE,
            FALSE,
            '[{"type":"group_header","text":"Filsafat Zaman Kuno, Filsafat Abad Pertengahan, dan Filsafat Timur"}]'::jsonb,
            '[{"pdf_file":"Kelas 180-189.pdf","pdf_page":1,"raw_title":"180.1 - 180.9 Subdivisi Standar dari Filsafat Zaman Kuno"}]'::jsonb,
            1,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '180.3'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '180.3',
            'Kamus Filsafat Zaman Kuno, Ensiklopedia Filsafat Zaman Kuno, Konkordans Filsafat Zaman Kuno',
            NULL,
            '180.3 Kamus Filsafat Zaman Kuno, Ensiklopedia Filsafat Zaman Kuno, Konkordans Filsafat Zaman Kuno',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '180' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Filsafat Zaman Kuno, Filsafat Abad Pertengahan, dan Filsafat Timur"}]'::jsonb,
            '[{"pdf_file":"Kelas 180-189.pdf","pdf_page":1,"raw_title":"180.3 Kamus Filsafat Zaman Kuno, Ensiklopedia Filsafat Zaman Kuno, Konkordans Filsafat Zaman Kuno"}]'::jsonb,
            1,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '180.5'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '180.5',
            'Terbitan Berseri Filsafat Zaman Kuno, Terbitan Berkala Filsafat Zaman Kuno',
            NULL,
            '180.5 Terbitan Berseri Filsafat Zaman Kuno, Terbitan Berkala Filsafat Zaman Kuno',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '180' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Filsafat Zaman Kuno, Filsafat Abad Pertengahan, dan Filsafat Timur"},{"type":"note","text":"Majalah filsafat zaman kuno, jurnal filsafat zaman kuno, buletin filsafat zaman kuno masuk ke kelas ini."}]'::jsonb,
            '[{"pdf_file":"Kelas 180-189.pdf","pdf_page":1,"raw_title":"180.5 Terbitan Berseri Filsafat Zaman Kuno, Terbitan Berkala Filsafat Zaman Kuno"}]'::jsonb,
            1,
            'Majalah filsafat zaman kuno, jurnal filsafat zaman kuno, buletin filsafat zaman kuno masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '180.9'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '180.9',
            'Sejarah Filsafat Kuno',
            NULL,
            '180.9 Sejarah Filsafat Kuno',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '180' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Filsafat Zaman Kuno, Filsafat Abad Pertengahan, dan Filsafat Timur"}]'::jsonb,
            '[{"pdf_file":"Kelas 180-189.pdf","pdf_page":1,"raw_title":"180.9 Sejarah Filsafat Kuno"}]'::jsonb,
            1,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '180.25'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '180.25',
            'Direktori Filsafat',
            NULL,
            '180.25 Direktori Filsafat',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '180' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Filsafat Zaman Kuno, Filsafat Abad Pertengahan, dan Filsafat Timur"}]'::jsonb,
            '[{"pdf_file":"Kelas 180-189.pdf","pdf_page":1,"raw_title":"180.25 Direktori Filsafat"}]'::jsonb,
            1,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '181'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '181',
            'Filsafat Timur',
            NULL,
            '181 Filsafat Timur',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '180' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Filsafat Timur"}]'::jsonb,
            '[{"pdf_file":"Kelas 180-189.pdf","pdf_page":2,"raw_title":"181 Filsafat Timur"}]'::jsonb,
            2,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '182'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '182',
            'Filsafat Yunani Sebelum Socrates',
            NULL,
            '182 Filsafat Yunani Sebelum Socrates',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '180' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Filsafat Timur"}]'::jsonb,
            '[{"pdf_file":"Kelas 180-189.pdf","pdf_page":4,"raw_title":"182 Filsafat Yunani Sebelum Socrates"}]'::jsonb,
            4,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '183'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '183',
            'Sofistik, Socrates, Filsafat Yunani yang Berkaitan',
            NULL,
            '183 Sofistik, Socrates, Filsafat Yunani yang Berkaitan',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '180' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Filsafat Timur"}]'::jsonb,
            '[{"pdf_file":"Kelas 180-189.pdf","pdf_page":5,"raw_title":"183 Sofistik, Socrates, Filsafat Yunani yang Berkaitan"}]'::jsonb,
            5,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '184'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '184',
            'Filsafat Plato',
            NULL,
            '184 Filsafat Plato',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '180' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Filsafat Timur"},{"type":"exclusion_note","text":"Jangan digunakan untuk untuk modern Platonisme; kelaskan di 141.2."}]'::jsonb,
            '[{"pdf_file":"Kelas 180-189.pdf","pdf_page":5,"raw_title":"184 Filsafat Plato"}]'::jsonb,
            5,
            'Jangan digunakan untuk untuk modern Platonisme; kelaskan di 141.2.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '185'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '185',
            'Filsafat Aristoteles',
            NULL,
            '185 Filsafat Aristoteles',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '180' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Filsafat Timur"},{"type":"exclusion_note","text":"Jangan digunakan untuk untuk neo-Aristotelianisme; kelaskan di 149.91."}]'::jsonb,
            '[{"pdf_file":"Kelas 180-189.pdf","pdf_page":5,"raw_title":"185 Filsafat Aristoteles"}]'::jsonb,
            5,
            'Jangan digunakan untuk untuk neo-Aristotelianisme; kelaskan di 149.91.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '186'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '186',
            'Filsafat Skeptik dan Neoplatonik',
            NULL,
            '186 Filsafat Skeptik dan Neoplatonik',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '180' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Filsafat Timur"}]'::jsonb,
            '[{"pdf_file":"Kelas 180-189.pdf","pdf_page":5,"raw_title":"186 Filsafat Skeptik dan Neoplatonik"}]'::jsonb,
            5,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '187'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '187',
            'Filsafat Epikurea',
            NULL,
            '187 Filsafat Epikurea',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '180' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Filsafat Timur"}]'::jsonb,
            '[{"pdf_file":"Kelas 180-189.pdf","pdf_page":6,"raw_title":"187 Filsafat Epikurea"}]'::jsonb,
            6,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '188'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '188',
            'Filsafat Stoik',
            NULL,
            '188 Filsafat Stoik',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '180' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Filsafat Timur"}]'::jsonb,
            '[{"pdf_file":"Kelas 180-189.pdf","pdf_page":6,"raw_title":"188 Filsafat Stoik"}]'::jsonb,
            6,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '189'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '189',
            'Filsafat Barat Abad Pertengahan',
            NULL,
            '189 Filsafat Barat Abad Pertengahan',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '180' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Filsafat Timur"},{"type":"note","text":"Filsafat masa-masa awal Kristen, filsafat Patristik masuk ke kelas ini."}]'::jsonb,
            '[{"pdf_file":"Kelas 180-189.pdf","pdf_page":6,"raw_title":"189 Filsafat Barat Abad Pertengahan"}]'::jsonb,
            6,
            'Filsafat masa-masa awal Kristen, filsafat Patristik masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '191'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '191',
            'Filsafat Amerika Serikat, Filsafat Kanada',
            NULL,
            '191 Filsafat Amerika Serikat, Filsafat Kanada',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '190' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Filsafat Barat Modern dan Selain Filsafat Timur"},{"type":"note","text":"Filsafat Amerika Utara masuk ke kelas ini."}]'::jsonb,
            '[{"pdf_file":"Kelas 190-199.pdf","pdf_page":1,"raw_title":"191 Filsafat Amerika Serikat, Filsafat Kanada"}]'::jsonb,
            1,
            'Filsafat Amerika Utara masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '192'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '192',
            'Filsafat Britania Raya, Filsafat Inggris',
            NULL,
            '192 Filsafat Britania Raya, Filsafat Inggris',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '190' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Filsafat Barat Modern dan Selain Filsafat Timur"}]'::jsonb,
            '[{"pdf_file":"Kelas 190-199.pdf","pdf_page":1,"raw_title":"192 Filsafat Britania Raya, Filsafat Inggris"}]'::jsonb,
            1,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '193'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '193',
            'Filsafat Jerman, Filsafat Austria',
            NULL,
            '193 Filsafat Jerman, Filsafat Austria',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '190' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Filsafat Barat Modern dan Selain Filsafat Timur"}]'::jsonb,
            '[{"pdf_file":"Kelas 190-199.pdf","pdf_page":1,"raw_title":"193 Filsafat Jerman, Filsafat Austria"}]'::jsonb,
            1,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '194'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '194',
            'Filsafat Prancis',
            NULL,
            '194 Filsafat Prancis',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '190' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Filsafat Barat Modern dan Selain Filsafat Timur"}]'::jsonb,
            '[{"pdf_file":"Kelas 190-199.pdf","pdf_page":1,"raw_title":"194 Filsafat Prancis"}]'::jsonb,
            1,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '195'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '195',
            'Filsafat Italia',
            NULL,
            '195 Filsafat Italia',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '190' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Filsafat Barat Modern dan Selain Filsafat Timur"}]'::jsonb,
            '[{"pdf_file":"Kelas 190-199.pdf","pdf_page":1,"raw_title":"195 Filsafat Italia"}]'::jsonb,
            1,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '196.1'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '196.1',
            'Filsafat Spanyol',
            NULL,
            '196.1 Filsafat Spanyol',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '190' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Filsafat Barat Modern dan Selain Filsafat Timur"}]'::jsonb,
            '[{"pdf_file":"Kelas 190-199.pdf","pdf_page":1,"raw_title":"196.1 Filsafat Spanyol"}]'::jsonb,
            1,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '196.9'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '196.9',
            'Filsafat Portugal',
            NULL,
            '196.9 Filsafat Portugal',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '190' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Filsafat Barat Modern dan Selain Filsafat Timur"}]'::jsonb,
            '[{"pdf_file":"Kelas 190-199.pdf","pdf_page":1,"raw_title":"196.9 Filsafat Portugal"}]'::jsonb,
            1,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '197'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '197',
            'Filsafat Rusia',
            NULL,
            '197 Filsafat Rusia',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '190' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Filsafat Barat Modern dan Selain Filsafat Timur"}]'::jsonb,
            '[{"pdf_file":"Kelas 190-199.pdf","pdf_page":1,"raw_title":"197 Filsafat Rusia"}]'::jsonb,
            1,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '198'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '198',
            'Filsafat Skandinavia',
            NULL,
            '198 Filsafat Skandinavia',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '190' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Filsafat Barat Modern dan Selain Filsafat Timur"}]'::jsonb,
            '[{"pdf_file":"Kelas 190-199.pdf","pdf_page":2,"raw_title":"198 Filsafat Skandinavia"}]'::jsonb,
            2,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '199'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '199',
            'Filsafat di Negara-negara Lain',
            NULL,
            '199 Filsafat di Negara-negara Lain',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '190' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Filsafat Barat Modern dan Selain Filsafat Timur"},{"type":"note","text":"Tambahkan pada nomor dasar 199 notasi 4 - 9 dari Tabel 2 ."},{"type":"example","text":"Contoh: filsafat Meksiko 199.72."},{"type":"exclusion_note","text":"Jangan digunakan untuk filsafat Asia, filsafat Eropa, filsafat Amerika."}]'::jsonb,
            '[{"pdf_file":"Kelas 190-199.pdf","pdf_page":2,"raw_title":"199 Filsafat di Negara-negara Lain"}]'::jsonb,
            2,
            'Tambahkan pada nomor dasar 199 notasi 4 - 9 dari Tabel 2 .
Contoh: filsafat Meksiko 199.72.
Jangan digunakan untuk filsafat Asia, filsafat Eropa, filsafat Amerika.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '160.119'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '160.119',
            'Logika Klasik',
            NULL,
            '160.119 Logika Klasik',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '160.11' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Filosofi Logika, Logika, Ilmu tentang Pemikiran"},{"type":"note","text":"Free logic masuk ke kelas ini."}]'::jsonb,
            '[{"pdf_file":"Kelas 160-169.pdf","pdf_page":1,"raw_title":"160.119 Logika Klasik"}]'::jsonb,
            1,
            'Free logic masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '170.9598'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '170.9598',
            'Etika di Indonesia, Sejarah Filsafat Moral di Indonesia',
            NULL,
            '170.9598 Etika di Indonesia, Sejarah Filsafat Moral di Indonesia',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '170.9' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Etika, Filsafat Moral"},{"type":"note","text":"Tambahkan notasi dari Tabel 2 Perluasan Wilayah Indonesia apabila diperlukan."},{"type":"example","text":"Contoh: etika dan filsafat moral di Indonesia 170.9598, sejarah etika dan filsafat moral di indonesia 170.9598."},{"type":"note","text":"Sistem Etika"}]'::jsonb,
            '[{"pdf_file":"Kelas 170-179.pdf","pdf_page":2,"raw_title":"170.9598 Etika di Indonesia, Sejarah Filsafat Moral di Indonesia"}]'::jsonb,
            2,
            'Tambahkan notasi dari Tabel 2 Perluasan Wilayah Indonesia apabila diperlukan.
Contoh: etika dan filsafat moral di Indonesia 170.9598, sejarah etika dan filsafat moral di indonesia 170.9598.
Sistem Etika'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '171.1'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '171.1',
            'Sistem Etika Berdasarkan Otoritas',
            NULL,
            '171.1 Sistem Etika Berdasarkan Otoritas',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '171' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Etika, Filsafat Moral"}]'::jsonb,
            '[{"pdf_file":"Kelas 170-179.pdf","pdf_page":2,"raw_title":"171.1 Sistem Etika Berdasarkan Otoritas"}]'::jsonb,
            2,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '171.2'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '171.2',
            'Sistem Etika Berdasarkan Intuisi',
            NULL,
            '171.2 Sistem Etika Berdasarkan Intuisi',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '171' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Etika, Filsafat Moral"},{"type":"note","text":"Sistem etika berdasarkan pertimbangan moral masuk ke kelas ini."},{"type":"note","text":"Begitu juga deontologi, hukum alam, humanisme, eksistensialisme, stoikisme."}]'::jsonb,
            '[{"pdf_file":"Kelas 170-179.pdf","pdf_page":2,"raw_title":"171.2 Sistem Etika Berdasarkan Intuisi"}]'::jsonb,
            2,
            'Sistem etika berdasarkan pertimbangan moral masuk ke kelas ini.
Begitu juga deontologi, hukum alam, humanisme, eksistensialisme, stoikisme.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '171.3'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '171.3',
            'Perfeksionisme',
            NULL,
            '171.3 Perfeksionisme',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '171' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Etika, Filsafat Moral"}]'::jsonb,
            '[{"pdf_file":"Kelas 170-179.pdf","pdf_page":2,"raw_title":"171.3 Perfeksionisme"}]'::jsonb,
            2,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '171.4'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '171.4',
            'Hedonisme',
            NULL,
            '171.4 Hedonisme',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '171' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Etika, Filsafat Moral"}]'::jsonb,
            '[{"pdf_file":"Kelas 170-179.pdf","pdf_page":2,"raw_title":"171.4 Hedonisme"}]'::jsonb,
            2,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '171.5'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '171.5',
            'Konsekuensialisme dan Utilitarianisme',
            NULL,
            '171.5 Konsekuensialisme dan Utilitarianisme',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '171' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Etika, Filsafat Moral"}]'::jsonb,
            '[{"pdf_file":"Kelas 170-179.pdf","pdf_page":2,"raw_title":"171.5 Konsekuensialisme dan Utilitarianisme"}]'::jsonb,
            2,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '171.6'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '171.6',
            'Sistem Etika Berdasarkan Hati Nurani',
            NULL,
            '171.6 Sistem Etika Berdasarkan Hati Nurani',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '171' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Etika, Filsafat Moral"}]'::jsonb,
            '[{"pdf_file":"Kelas 170-179.pdf","pdf_page":2,"raw_title":"171.6 Sistem Etika Berdasarkan Hati Nurani"}]'::jsonb,
            2,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '171.7'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '171.7',
            'Sistem Etika Berdasarkan Biologis dan Faktor Sosial',
            NULL,
            '171.7 Sistem Etika Berdasarkan Biologis dan Faktor Sosial',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '171' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Etika, Filsafat Moral"}]'::jsonb,
            '[{"pdf_file":"Kelas 170-179.pdf","pdf_page":2,"raw_title":"171.7 Sistem Etika Berdasarkan Biologis dan Faktor Sosial"}]'::jsonb,
            2,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '171.8'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '171.8',
            'Sistem Etika Berdasarkan Altruisme',
            NULL,
            '171.8 Sistem Etika Berdasarkan Altruisme',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '171' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Etika, Filsafat Moral"}]'::jsonb,
            '[{"pdf_file":"Kelas 170-179.pdf","pdf_page":3,"raw_title":"171.8 Sistem Etika Berdasarkan Altruisme"}]'::jsonb,
            3,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '171.9'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '171.9',
            'Sistem Etika Berdasarkan Egoisme, Sistem Etika Berdasarkan Ego',
            NULL,
            '171.9 Sistem Etika Berdasarkan Egoisme, Sistem Etika Berdasarkan Ego',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '171' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Etika, Filsafat Moral"},{"type":"note","text":"Etika Politik"}]'::jsonb,
            '[{"pdf_file":"Kelas 170-179.pdf","pdf_page":3,"raw_title":"171.9 Sistem Etika Berdasarkan Egoisme, Sistem Etika Berdasarkan Ego"}]'::jsonb,
            3,
            'Etika Politik'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '172.1'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '172.1',
            'Hubungan Antara Individu dengan Negara',
            NULL,
            '172.1 Hubungan Antara Individu dengan Negara',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '172' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Etika, Filsafat Moral"},{"type":"note","text":"Patuh pada hukum, taat hukum, patuh bayar pajak, taat pajak masuk ke kelas ini."}]'::jsonb,
            '[{"pdf_file":"Kelas 170-179.pdf","pdf_page":3,"raw_title":"172.1 Hubungan Antara Individu dengan Negara"}]'::jsonb,
            3,
            'Patuh pada hukum, taat hukum, patuh bayar pajak, taat pajak masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '172.2'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '172.2',
            'Kewajiban Negara dan Pemerintah',
            NULL,
            '172.2 Kewajiban Negara dan Pemerintah',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '172' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Etika, Filsafat Moral"},{"type":"note","text":"Jaminan keamanan, keadilan, pendidikan bagi warga masuk ke kelas ini."}]'::jsonb,
            '[{"pdf_file":"Kelas 170-179.pdf","pdf_page":3,"raw_title":"172.2 Kewajiban Negara dan Pemerintah"}]'::jsonb,
            3,
            'Jaminan keamanan, keadilan, pendidikan bagi warga masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '172.4'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '172.4',
            'Etika Hubungan Internasional',
            NULL,
            '172.4 Etika Hubungan Internasional',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '172' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Etika, Filsafat Moral"},{"type":"note","text":"Etika hubungan antarnegara, etika gencatan senjata masuk ke kelas ini."}]'::jsonb,
            '[{"pdf_file":"Kelas 170-179.pdf","pdf_page":3,"raw_title":"172.4 Etika Hubungan Internasional"}]'::jsonb,
            3,
            'Etika hubungan antarnegara, etika gencatan senjata masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '174.1'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '174.1',
            'Etika Karyawan, Etika Pegawai',
            NULL,
            '174.1 Etika Karyawan, Etika Pegawai',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '174' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Etika, Filsafat Moral"},{"type":"note","text":"Kode etik karyawan, kode etik pegawai masuk ke kelas ini."}]'::jsonb,
            '[{"pdf_file":"Kelas 170-179.pdf","pdf_page":4,"raw_title":"174.1 Etika Karyawan, Etika Pegawai"}]'::jsonb,
            4,
            'Kode etik karyawan, kode etik pegawai masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '174.2'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '174.2',
            'Etika Medis, Etika Kesehatan',
            NULL,
            '174.2 Etika Medis, Etika Kesehatan',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '174' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Etika, Filsafat Moral"},{"type":"note","text":"Etika kedokteran, etika keperawatan, etika kebidanan masuk ke kelas ini."},{"type":"note","text":"Begitu juga kode etik kedokteran, kode etik keperawatan, kode etik kebidanan."}]'::jsonb,
            '[{"pdf_file":"Kelas 170-179.pdf","pdf_page":4,"raw_title":"174.2 Etika Medis, Etika Kesehatan"}]'::jsonb,
            4,
            'Etika kedokteran, etika keperawatan, etika kebidanan masuk ke kelas ini.
Begitu juga kode etik kedokteran, kode etik keperawatan, kode etik kebidanan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '174.4'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '174.4',
            'Etika Bisnis',
            NULL,
            '174.4 Etika Bisnis',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '174' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Etika, Filsafat Moral"},{"type":"note","text":"Kode etik bisnis masuk ke kelas ini."}]'::jsonb,
            '[{"pdf_file":"Kelas 170-179.pdf","pdf_page":4,"raw_title":"174.4 Etika Bisnis"}]'::jsonb,
            4,
            'Kode etik bisnis masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '174.9'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '174.9',
            'Etika Profesi Lainnya',
            NULL,
            '174.9 Etika Profesi Lainnya',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '174' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Etika, Filsafat Moral"},{"type":"note","text":"Tambahkan pada nomor dasar 174.9 notasi 001 - 999."},{"type":"example","text":"Contoh: kode etik polisi, kode etik kepolisian 174.936323; kode etik jurnalistik 174.90704; kode etik pustakawan 174.902092; kode etik"},{"type":"note","text":"guru 174.937092; kode etik pecinta alam, kode etik pramuka 174.936943; dan lain-lain."},{"type":"note","text":"Norma Etika Lainnya"}]'::jsonb,
            '[{"pdf_file":"Kelas 170-179.pdf","pdf_page":4,"raw_title":"174.9 Etika Profesi Lainnya"}]'::jsonb,
            4,
            'Tambahkan pada nomor dasar 174.9 notasi 001 - 999.
Contoh: kode etik polisi, kode etik kepolisian 174.936323; kode etik jurnalistik 174.90704; kode etik pustakawan 174.902092; kode etik
guru 174.937092; kode etik pecinta alam, kode etik pramuka 174.936943; dan lain-lain.
Norma Etika Lainnya'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '176.7'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '176.7',
            'Cabul dan Pornografi',
            NULL,
            '176.7 Cabul dan Pornografi',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '176' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Etika, Filsafat Moral"}]'::jsonb,
            '[{"pdf_file":"Kelas 170-179.pdf","pdf_page":4,"raw_title":"176.7 Cabul dan Pornografi"}]'::jsonb,
            4,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '177.1'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '177.1',
            'Rasa Hormat, Keramahtamahan, Ramah Tamah, Kesopanan',
            NULL,
            '177.1 Rasa Hormat, Keramahtamahan, Ramah Tamah, Kesopanan',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '177' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Etika, Filsafat Moral"}]'::jsonb,
            '[{"pdf_file":"Kelas 170-179.pdf","pdf_page":5,"raw_title":"177.1 Rasa Hormat, Keramahtamahan, Ramah Tamah, Kesopanan"}]'::jsonb,
            5,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '177.2'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '177.2',
            'Etika Percakapan',
            NULL,
            '177.2 Etika Percakapan',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '177' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Etika, Filsafat Moral"},{"type":"note","text":"Gosip, rumor, isu, rumor, gunjing, pergunjingan masuk ke kelas ini."}]'::jsonb,
            '[{"pdf_file":"Kelas 170-179.pdf","pdf_page":5,"raw_title":"177.2 Etika Percakapan"}]'::jsonb,
            5,
            'Gosip, rumor, isu, rumor, gunjing, pergunjingan masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '177.3'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '177.3',
            'Kebohongan, Fitnah, Umpatan',
            NULL,
            '177.3 Kebohongan, Fitnah, Umpatan',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '177' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Etika, Filsafat Moral"},{"type":"note","text":"Kata-kata kotor, pisuhan ala Surabaya masuk ke kelas ini."}]'::jsonb,
            '[{"pdf_file":"Kelas 170-179.pdf","pdf_page":5,"raw_title":"177.3 Kebohongan, Fitnah, Umpatan"}]'::jsonb,
            5,
            'Kata-kata kotor, pisuhan ala Surabaya masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '177.6'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '177.6',
            'Etika Persahabatan, Etika Pertemanan',
            NULL,
            '177.6 Etika Persahabatan, Etika Pertemanan',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '177' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Etika, Filsafat Moral"}]'::jsonb,
            '[{"pdf_file":"Kelas 170-179.pdf","pdf_page":5,"raw_title":"177.6 Etika Persahabatan, Etika Pertemanan"}]'::jsonb,
            5,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '177.7'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '177.7',
            'Etika Cinta, Etika Bercinta',
            NULL,
            '177.7 Etika Cinta, Etika Bercinta',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '177' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Etika, Filsafat Moral"},{"type":"note","text":"Amal, filantropi/kedermawanan masuk ke kelas ini."}]'::jsonb,
            '[{"pdf_file":"Kelas 170-179.pdf","pdf_page":5,"raw_title":"177.7 Etika Cinta, Etika Bercinta"}]'::jsonb,
            5,
            'Amal, filantropi/kedermawanan masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '179.1'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '179.1',
            'Etika Perlakuan terhadap Kehidupan, Etika Perlakuan terhadap Alam',
            NULL,
            '179.1 Etika Perlakuan terhadap Kehidupan, Etika Perlakuan terhadap Alam',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '179' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Etika, Filsafat Moral"},{"type":"note","text":"Respek terhadap kehidupan dan alam masuk ke kelas ini."}]'::jsonb,
            '[{"pdf_file":"Kelas 170-179.pdf","pdf_page":5,"raw_title":"179.1 Etika Perlakuan terhadap Kehidupan, Etika Perlakuan terhadap Alam"}]'::jsonb,
            5,
            'Respek terhadap kehidupan dan alam masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '179.3'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '179.3',
            'Etika Perlakuan terhadap Hewan, Etika Perlakuan terhadap Binatang',
            NULL,
            '179.3 Etika Perlakuan terhadap Hewan, Etika Perlakuan terhadap Binatang',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '179' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Etika, Filsafat Moral"},{"type":"note","text":"Respek terhadap hewan, respek terhadap binatang masuk ke kelas ini."}]'::jsonb,
            '[{"pdf_file":"Kelas 170-179.pdf","pdf_page":5,"raw_title":"179.3 Etika Perlakuan terhadap Hewan, Etika Perlakuan terhadap Binatang"}]'::jsonb,
            5,
            'Respek terhadap hewan, respek terhadap binatang masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '179.9'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '179.9',
            'Kebajikan',
            NULL,
            '179.9 Kebajikan',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '179' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Etika, Filsafat Moral"},{"type":"note","text":"Keramahan, kebijaksanaan, kepercayaan diri, kontrol diri masuk ke kelas ini."}]'::jsonb,
            '[{"pdf_file":"Kelas 170-179.pdf","pdf_page":5,"raw_title":"179.9 Kebajikan"}]'::jsonb,
            5,
            'Keramahan, kebijaksanaan, kepercayaan diri, kontrol diri masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '180.937'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '180.937',
            'Filsafat Romawi',
            NULL,
            '180.937 Filsafat Romawi',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '180.9' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Filsafat Zaman Kuno, Filsafat Abad Pertengahan, dan Filsafat Timur"},{"type":"note","text":"Filsafat Italia kuno masuk ke kelas ini."}]'::jsonb,
            '[{"pdf_file":"Kelas 180-189.pdf","pdf_page":1,"raw_title":"180.937 Filsafat Romawi"}]'::jsonb,
            1,
            'Filsafat Italia kuno masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '181.1'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '181.1',
            'Filsafat Timur Jauh dan Asia Selatan',
            NULL,
            '181.1 Filsafat Timur Jauh dan Asia Selatan',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '181' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Filsafat Timur"},{"type":"exclusion_note","text":"Jangan digunakan untuk filsafat Indonesia: kelaskan di 181.16."}]'::jsonb,
            '[{"pdf_file":"Kelas 180-189.pdf","pdf_page":2,"raw_title":"181.1 Filsafat Timur Jauh dan Asia Selatan"}]'::jsonb,
            2,
            'Jangan digunakan untuk filsafat Indonesia: kelaskan di 181.16.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '181.2'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '181.2',
            'Filsafat Mesir',
            NULL,
            '181.2 Filsafat Mesir',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '181' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Filsafat Timur"}]'::jsonb,
            '[{"pdf_file":"Kelas 180-189.pdf","pdf_page":3,"raw_title":"181.2 Filsafat Mesir"}]'::jsonb,
            3,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '181.3'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '181.3',
            'Filsafat Palestina, Filsafat Israel',
            NULL,
            '181.3 Filsafat Palestina, Filsafat Israel',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '181' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Filsafat Timur"},{"type":"exclusion_note","text":"Jangan digunakan untuk filsafat Yahudi: kelaskan di 181.06."}]'::jsonb,
            '[{"pdf_file":"Kelas 180-189.pdf","pdf_page":3,"raw_title":"181.3 Filsafat Palestina, Filsafat Israel"}]'::jsonb,
            3,
            'Jangan digunakan untuk filsafat Yahudi: kelaskan di 181.06.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '181.4'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '181.4',
            'Filsafat India',
            NULL,
            '181.4 Filsafat India',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '181' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Filsafat Timur"},{"type":"note","text":"Filsafat Hindu Brahma masuk ke kelas ini."},{"type":"note","text":"Begitu juga filsafat Sankhya, Mimamsa, Nyaya, Vaisesika, Patanjali, Lokayata, Ramanujacharya, Sankaracarya, Advaita, Visistadvaita,"},{"type":"note","text":"Vedanta, Madhavacharya, Dvaita, Bhedabheda, Nimbarka, Dvaitadvaita, Vallabhacarya, Suddhadvaita."}]'::jsonb,
            '[{"pdf_file":"Kelas 180-189.pdf","pdf_page":3,"raw_title":"181.4 Filsafat India"}]'::jsonb,
            3,
            'Filsafat Hindu Brahma masuk ke kelas ini.
Begitu juga filsafat Sankhya, Mimamsa, Nyaya, Vaisesika, Patanjali, Lokayata, Ramanujacharya, Sankaracarya, Advaita, Visistadvaita,
Vedanta, Madhavacharya, Dvaita, Bhedabheda, Nimbarka, Dvaitadvaita, Vallabhacarya, Suddhadvaita.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '181.5'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '181.5',
            'Filsafat Iran, Filsafat Persia',
            NULL,
            '181.5 Filsafat Iran, Filsafat Persia',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '181' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Filsafat Timur"}]'::jsonb,
            '[{"pdf_file":"Kelas 180-189.pdf","pdf_page":3,"raw_title":"181.5 Filsafat Iran, Filsafat Persia"}]'::jsonb,
            3,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '181.06'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '181.06',
            'Filsafat Yahudi',
            NULL,
            '181.06 Filsafat Yahudi',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '181' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Filsafat Timur"}]'::jsonb,
            '[{"pdf_file":"Kelas 180-189.pdf","pdf_page":2,"raw_title":"181.06 Filsafat Yahudi"}]'::jsonb,
            2,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '181.6'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '181.6',
            'Filsafat Iraq',
            NULL,
            '181.6 Filsafat Iraq',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '181' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Filsafat Timur"},{"type":"note","text":"Filsafat Assyria, filsafat Babilonia, filsafat Chaldea, filsafat Mesopotamia masuk ke kelas ini."}]'::jsonb,
            '[{"pdf_file":"Kelas 180-189.pdf","pdf_page":4,"raw_title":"181.6 Filsafat Iraq"}]'::jsonb,
            4,
            'Filsafat Assyria, filsafat Babilonia, filsafat Chaldea, filsafat Mesopotamia masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '181.8'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '181.8',
            'Filsafat Syria, Filsafat Lebanon',
            NULL,
            '181.8 Filsafat Syria, Filsafat Lebanon',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '181' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Filsafat Timur"},{"type":"note","text":"Filsafat Phoenicia masuk ke kelas ini."}]'::jsonb,
            '[{"pdf_file":"Kelas 180-189.pdf","pdf_page":4,"raw_title":"181.8 Filsafat Syria, Filsafat Lebanon"}]'::jsonb,
            4,
            'Filsafat Phoenicia masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '181.9'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '181.9',
            'Filsafat di Negara Timur Lainnya',
            NULL,
            '181.9 Filsafat di Negara Timur Lainnya',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '181' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Filsafat Timur"},{"type":"note","text":"Filsafat negara-negara bekas Uni Soviet, filsafat negara-negara Afrika Utara selain Mesir masuk ke kelas ini."}]'::jsonb,
            '[{"pdf_file":"Kelas 180-189.pdf","pdf_page":4,"raw_title":"181.9 Filsafat di Negara Timur Lainnya"}]'::jsonb,
            4,
            'Filsafat negara-negara bekas Uni Soviet, filsafat negara-negara Afrika Utara selain Mesir masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '181.043'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '181.043',
            'Filsafat Buddha',
            NULL,
            '181.043 Filsafat Buddha',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '181' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Filsafat Timur"}]'::jsonb,
            '[{"pdf_file":"Kelas 180-189.pdf","pdf_page":2,"raw_title":"181.043 Filsafat Buddha"}]'::jsonb,
            2,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '181.09561'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '181.09561',
            'Filsafat Shinto',
            NULL,
            '181.09561 Filsafat Shinto',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '181' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Filsafat Timur"}]'::jsonb,
            '[{"pdf_file":"Kelas 180-189.pdf","pdf_page":2,"raw_title":"181.09561 Filsafat Shinto"}]'::jsonb,
            2,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '182.1'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '182.1',
            'Filsafat Ionik',
            NULL,
            '182.1 Filsafat Ionik',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '182' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Filsafat Timur"}]'::jsonb,
            '[{"pdf_file":"Kelas 180-189.pdf","pdf_page":4,"raw_title":"182.1 Filsafat Ionik"}]'::jsonb,
            4,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '182.2'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '182.2',
            'Filsafat Pythagoras',
            NULL,
            '182.2 Filsafat Pythagoras',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '182' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Filsafat Timur"}]'::jsonb,
            '[{"pdf_file":"Kelas 180-189.pdf","pdf_page":4,"raw_title":"182.2 Filsafat Pythagoras"}]'::jsonb,
            4,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '182.3'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '182.3',
            'Filsafat Eleatik',
            NULL,
            '182.3 Filsafat Eleatik',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '182' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Filsafat Timur"}]'::jsonb,
            '[{"pdf_file":"Kelas 180-189.pdf","pdf_page":4,"raw_title":"182.3 Filsafat Eleatik"}]'::jsonb,
            4,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '182.4'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '182.4',
            'Filsafat Heraklitean',
            NULL,
            '182.4 Filsafat Heraklitean',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '182' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Filsafat Timur"}]'::jsonb,
            '[{"pdf_file":"Kelas 180-189.pdf","pdf_page":4,"raw_title":"182.4 Filsafat Heraklitean"}]'::jsonb,
            4,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '182.5'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '182.5',
            'Filsafat Empedoklean',
            NULL,
            '182.5 Filsafat Empedoklean',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '182' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Filsafat Timur"}]'::jsonb,
            '[{"pdf_file":"Kelas 180-189.pdf","pdf_page":4,"raw_title":"182.5 Filsafat Empedoklean"}]'::jsonb,
            4,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '182.7'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '182.7',
            'Filsafat Demokritean',
            NULL,
            '182.7 Filsafat Demokritean',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '182' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Filsafat Timur"}]'::jsonb,
            '[{"pdf_file":"Kelas 180-189.pdf","pdf_page":4,"raw_title":"182.7 Filsafat Demokritean"}]'::jsonb,
            4,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '182.8'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '182.8',
            'Filsafat Anaxagorean',
            NULL,
            '182.8 Filsafat Anaxagorean',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '182' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Filsafat Timur"}]'::jsonb,
            '[{"pdf_file":"Kelas 180-189.pdf","pdf_page":5,"raw_title":"182.8 Filsafat Anaxagorean"}]'::jsonb,
            5,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '183.1'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '183.1',
            'Filsafat Sofistik',
            NULL,
            '183.1 Filsafat Sofistik',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '183' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Filsafat Timur"}]'::jsonb,
            '[{"pdf_file":"Kelas 180-189.pdf","pdf_page":5,"raw_title":"183.1 Filsafat Sofistik"}]'::jsonb,
            5,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '183.2'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '183.2',
            'Filsafat Sokratik, Filsafat Socrates',
            NULL,
            '183.2 Filsafat Sokratik, Filsafat Socrates',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '183' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Filsafat Timur"}]'::jsonb,
            '[{"pdf_file":"Kelas 180-189.pdf","pdf_page":5,"raw_title":"183.2 Filsafat Sokratik, Filsafat Socrates"}]'::jsonb,
            5,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '183.4'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '183.4',
            'Filsafat Cynic',
            NULL,
            '183.4 Filsafat Cynic',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '183' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Filsafat Timur"}]'::jsonb,
            '[{"pdf_file":"Kelas 180-189.pdf","pdf_page":5,"raw_title":"183.4 Filsafat Cynic"}]'::jsonb,
            5,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '183.5'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '183.5',
            'Filsafat Cyrenaic',
            NULL,
            '183.5 Filsafat Cyrenaic',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '183' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Filsafat Timur"}]'::jsonb,
            '[{"pdf_file":"Kelas 180-189.pdf","pdf_page":5,"raw_title":"183.5 Filsafat Cyrenaic"}]'::jsonb,
            5,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '183.6'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '183.6',
            'Filsafat Megaric',
            NULL,
            '183.6 Filsafat Megaric',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '183' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Filsafat Timur"}]'::jsonb,
            '[{"pdf_file":"Kelas 180-189.pdf","pdf_page":5,"raw_title":"183.6 Filsafat Megaric"}]'::jsonb,
            5,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '183.7'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '183.7',
            'Filsafat Elian, Filsafat Eretrian',
            NULL,
            '183.7 Filsafat Elian, Filsafat Eretrian',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '183' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Filsafat Timur"}]'::jsonb,
            '[{"pdf_file":"Kelas 180-189.pdf","pdf_page":5,"raw_title":"183.7 Filsafat Elian, Filsafat Eretrian"}]'::jsonb,
            5,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '186.1'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '186.1',
            'Filsafat Pyrrhonic',
            NULL,
            '186.1 Filsafat Pyrrhonic',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '186' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Filsafat Timur"}]'::jsonb,
            '[{"pdf_file":"Kelas 180-189.pdf","pdf_page":5,"raw_title":"186.1 Filsafat Pyrrhonic"}]'::jsonb,
            5,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '186.2'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '186.2',
            'Filsafat New Academy',
            NULL,
            '186.2 Filsafat New Academy',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '186' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Filsafat Timur"}]'::jsonb,
            '[{"pdf_file":"Kelas 180-189.pdf","pdf_page":5,"raw_title":"186.2 Filsafat New Academy"}]'::jsonb,
            5,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '186.3'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '186.3',
            'Filsafat Eclektis',
            NULL,
            '186.3 Filsafat Eclektis',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '186' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Filsafat Timur"}]'::jsonb,
            '[{"pdf_file":"Kelas 180-189.pdf","pdf_page":6,"raw_title":"186.3 Filsafat Eclektis"}]'::jsonb,
            6,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '186.4'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '186.4',
            'Filsafat Neoplatonis',
            NULL,
            '186.4 Filsafat Neoplatonis',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '186' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Filsafat Timur"},{"type":"exclusion_note","text":"Jangan digunakan untuk neoplatonisme modern; kelaskan di 141.2."}]'::jsonb,
            '[{"pdf_file":"Kelas 180-189.pdf","pdf_page":6,"raw_title":"186.4 Filsafat Neoplatonis"}]'::jsonb,
            6,
            'Jangan digunakan untuk neoplatonisme modern; kelaskan di 141.2.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '189.2'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '189.2',
            'Filsafat Patristik',
            NULL,
            '189.2 Filsafat Patristik',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '189' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Filsafat Timur"}]'::jsonb,
            '[{"pdf_file":"Kelas 180-189.pdf","pdf_page":6,"raw_title":"189.2 Filsafat Patristik"}]'::jsonb,
            6,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '189.4'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '189.4',
            'Filsafat Skolastik',
            NULL,
            '189.4 Filsafat Skolastik',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '189' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Filsafat Timur"},{"type":"exclusion_note","text":"Jangan digunakan untuk untuk neo-Scholasticism; kelaskan di 149.91."}]'::jsonb,
            '[{"pdf_file":"Kelas 180-189.pdf","pdf_page":6,"raw_title":"189.4 Filsafat Skolastik"}]'::jsonb,
            6,
            'Jangan digunakan untuk untuk neo-Scholasticism; kelaskan di 149.91.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '189.5'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '189.5',
            'Filsafat Mystik',
            NULL,
            '189.5 Filsafat Mystik',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '189' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Filsafat Timur"}]'::jsonb,
            '[{"pdf_file":"Kelas 180-189.pdf","pdf_page":6,"raw_title":"189.5 Filsafat Mystik"}]'::jsonb,
            6,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '198.1'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '198.1',
            'Filsafat Norwegia',
            NULL,
            '198.1 Filsafat Norwegia',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '198' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Filsafat Barat Modern dan Selain Filsafat Timur"}]'::jsonb,
            '[{"pdf_file":"Kelas 190-199.pdf","pdf_page":2,"raw_title":"198.1 Filsafat Norwegia"}]'::jsonb,
            2,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '198.5'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '198.5',
            'Filsafat Swedia',
            NULL,
            '198.5 Filsafat Swedia',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '198' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Filsafat Barat Modern dan Selain Filsafat Timur"}]'::jsonb,
            '[{"pdf_file":"Kelas 190-199.pdf","pdf_page":2,"raw_title":"198.5 Filsafat Swedia"}]'::jsonb,
            2,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '198.8'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '198.8',
            'Filsafat Finlandia',
            NULL,
            '198.8 Filsafat Finlandia',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '198' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Filsafat Barat Modern dan Selain Filsafat Timur"}]'::jsonb,
            '[{"pdf_file":"Kelas 190-199.pdf","pdf_page":2,"raw_title":"198.8 Filsafat Finlandia"}]'::jsonb,
            2,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '198.9'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '198.9',
            'Filsafat Denmark',
            NULL,
            '198.9 Filsafat Denmark',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '198' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Filsafat Barat Modern dan Selain Filsafat Timur"}]'::jsonb,
            '[{"pdf_file":"Kelas 190-199.pdf","pdf_page":2,"raw_title":"198.9 Filsafat Denmark"}]'::jsonb,
            2,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '160.1198'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '160.1198',
            'Logika Nonklasik',
            NULL,
            '160.1198 Logika Nonklasik',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '160.119' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Filosofi Logika, Logika, Ilmu tentang Pemikiran"}]'::jsonb,
            '[{"pdf_file":"Kelas 160-169.pdf","pdf_page":1,"raw_title":"160.1198 Logika Nonklasik"}]'::jsonb,
            1,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '172.42'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '172.42',
            'Etika Perang dan Damai',
            NULL,
            '172.42 Etika Perang dan Damai',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '172.4' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Etika, Filsafat Moral"}]'::jsonb,
            '[{"pdf_file":"Kelas 170-179.pdf","pdf_page":3,"raw_title":"172.42 Etika Perang dan Damai"}]'::jsonb,
            3,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '174.22'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '174.22',
            'Sumpah Hipokrates',
            NULL,
            '174.22 Sumpah Hipokrates',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '174.2' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Etika, Filsafat Moral"}]'::jsonb,
            '[{"pdf_file":"Kelas 170-179.pdf","pdf_page":4,"raw_title":"174.22 Sumpah Hipokrates"}]'::jsonb,
            4,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '181.11'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '181.11',
            'Filsafat Cina Tiongkok dan Filsafat Korea',
            NULL,
            '181.11 Filsafat Cina Tiongkok dan Filsafat Korea',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '181.1' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Filsafat Timur"},{"type":"note","text":"Filsafat Cina dan filsafat Korea atau filsafat Cina saja masuk ke kelas ini."},{"type":"exclusion_note","text":"Jangan digunakan untuk atau filsafat Korea saja; kelaskan di 181.119."}]'::jsonb,
            '[{"pdf_file":"Kelas 180-189.pdf","pdf_page":2,"raw_title":"181.11 Filsafat Cina Tiongkok dan Filsafat Korea"}]'::jsonb,
            2,
            'Filsafat Cina dan filsafat Korea atau filsafat Cina saja masuk ke kelas ini.
Jangan digunakan untuk atau filsafat Korea saja; kelaskan di 181.119.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '181.12'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '181.12',
            'Filsafat Jepang',
            NULL,
            '181.12 Filsafat Jepang',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '181.1' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Filsafat Timur"},{"type":"exclusion_note","text":"Jangan digunakan untuk filsafat Shinto; kelaskan di 181.09561."}]'::jsonb,
            '[{"pdf_file":"Kelas 180-189.pdf","pdf_page":2,"raw_title":"181.12 Filsafat Jepang"}]'::jsonb,
            2,
            'Jangan digunakan untuk filsafat Shinto; kelaskan di 181.09561.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '181.15'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '181.15',
            'Filsafat Pakistan dan Filsafat Bangladesh',
            NULL,
            '181.15 Filsafat Pakistan dan Filsafat Bangladesh',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '181.1' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Filsafat Timur"}]'::jsonb,
            '[{"pdf_file":"Kelas 180-189.pdf","pdf_page":3,"raw_title":"181.15 Filsafat Pakistan dan Filsafat Bangladesh"}]'::jsonb,
            3,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '181.16'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '181.16',
            'Filsafat Indonesia',
            NULL,
            '181.16 Filsafat Indonesia',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '181.1' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Filsafat Timur"},{"type":"note","text":"Filsafat Pancasila masuk ke kelas ini."},{"type":"note","text":"Begitu juga filsafat Jawa, kejawen."}]'::jsonb,
            '[{"pdf_file":"Kelas 180-189.pdf","pdf_page":3,"raw_title":"181.16 Filsafat Indonesia"}]'::jsonb,
            3,
            'Filsafat Pancasila masuk ke kelas ini.
Begitu juga filsafat Jawa, kejawen.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '181.17'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '181.17',
            'Filsafat Filipina',
            NULL,
            '181.17 Filsafat Filipina',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '181.1' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Filsafat Timur"}]'::jsonb,
            '[{"pdf_file":"Kelas 180-189.pdf","pdf_page":3,"raw_title":"181.17 Filsafat Filipina"}]'::jsonb,
            3,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '181.19'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '181.19',
            'Filsafat Negara-negara di Asia Tenggara Lainnya',
            NULL,
            '181.19 Filsafat Negara-negara di Asia Tenggara Lainnya',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '181.1' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Filsafat Timur"},{"type":"note","text":"Tambahkan pada nomor dasar 181.19 dengan mengikuti angka 59 notasi 591 - 597 Tabel 2 ."},{"type":"example","text":"Contoh: filsafat Thailand 181.193 (bukan 181.19593), filsafat Malaysia 181.1951 (bukan 181.195951)."}]'::jsonb,
            '[{"pdf_file":"Kelas 180-189.pdf","pdf_page":3,"raw_title":"181.19 Filsafat Negara-negara di Asia Tenggara Lainnya"}]'::jsonb,
            3,
            'Tambahkan pada nomor dasar 181.19 dengan mengikuti angka 59 notasi 591 - 597 Tabel 2 .
Contoh: filsafat Thailand 181.193 (bukan 181.19593), filsafat Malaysia 181.1951 (bukan 181.195951).'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '181.45'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '181.45',
            'Filsafat Yoga',
            NULL,
            '181.45 Filsafat Yoga',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '181.4' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Filsafat Timur"},{"type":"note","text":"Karya interdisipliner tentang yoga masuk ke kelas ini."}]'::jsonb,
            '[{"pdf_file":"Kelas 180-189.pdf","pdf_page":3,"raw_title":"181.45 Filsafat Yoga"}]'::jsonb,
            3,
            'Karya interdisipliner tentang yoga masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '181.92'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '181.92',
            'Filsafat Arab',
            NULL,
            '181.92 Filsafat Arab',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '181.9' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Filsafat Timur"},{"type":"note","text":"Filsafat Arab Islam masuk ke kelas ini."},{"type":"exclusion_note","text":"Jangan digunakan untuk filsafat Islam; kelaskan di 297.01, 297.71, atau 2X7.1."},{"type":"note","text":"Filsafat Yunani"}]'::jsonb,
            '[{"pdf_file":"Kelas 180-189.pdf","pdf_page":4,"raw_title":"181.92 Filsafat Arab"}]'::jsonb,
            4,
            'Filsafat Arab Islam masuk ke kelas ini.
Jangan digunakan untuk filsafat Islam; kelaskan di 297.01, 297.71, atau 2X7.1.
Filsafat Yunani'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '181.112'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '181.112',
            'Filsafat Konfusius, Konfusianisme',
            NULL,
            '181.112 Filsafat Konfusius, Konfusianisme',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '181.11' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Filsafat Timur"},{"type":"note","text":"Karya interdisipliner tentang konfusianisme masuk ke kelas ini."},{"type":"note","text":"Begitu juga filsafat Neo-Konfusian."}]'::jsonb,
            '[{"pdf_file":"Kelas 180-189.pdf","pdf_page":2,"raw_title":"181.112 Filsafat Konfusius, Konfusianisme"}]'::jsonb,
            2,
            'Karya interdisipliner tentang konfusianisme masuk ke kelas ini.
Begitu juga filsafat Neo-Konfusian.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '181.114'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '181.114',
            'Filsafat Tao',
            NULL,
            '181.114 Filsafat Tao',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '181.11' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Filsafat Timur"}]'::jsonb,
            '[{"pdf_file":"Kelas 180-189.pdf","pdf_page":2,"raw_title":"181.114 Filsafat Tao"}]'::jsonb,
            2,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '181.115'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '181.115',
            'Filsafat Mohis, Filsafat Dialecticianis, Filsafat Legalis',
            NULL,
            '181.115 Filsafat Mohis, Filsafat Dialecticianis, Filsafat Legalis',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '181.11' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Filsafat Timur"}]'::jsonb,
            '[{"pdf_file":"Kelas 180-189.pdf","pdf_page":2,"raw_title":"181.115 Filsafat Mohis, Filsafat Dialecticianis, Filsafat Legalis"}]'::jsonb,
            2,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '181.119'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '181.119',
            'Filsafat Korea',
            NULL,
            '181.119 Filsafat Korea',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '181.11' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Filsafat Timur"}]'::jsonb,
            '[{"pdf_file":"Kelas 180-189.pdf","pdf_page":2,"raw_title":"181.119 Filsafat Korea"}]'::jsonb,
            2,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    RAISE NOTICE 'Bagian 3 (DDC 160-199) BERHASIL DIIMPOR (Diunggah: %, Dilewati: %).', v_inserted_count, v_skipped_count;
END $$;
