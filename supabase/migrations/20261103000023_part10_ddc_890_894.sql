-- ====================================================================
-- Maktabah Elektronik — DDC 890–894 (Kesusastraan Indo-Eropa Lain, Semit, Afro-Asiatik & Altaik) (Bagian 10 dari 11)
-- Total Entri: 87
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
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '891'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '891',
            'Kesusastraan Indo-Eropa Timur dan Celtic',
            NULL,
            '891 Kesusastraan Indo-Eropa Timur dan Celtic',
            2,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '800' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kesusastraan Indo-Eropa Timur dan Celtic"},{"type":"note","text":"Kesusastraan Indo-Eropa Timur dan Celtic atau kesusastraan Indo-Eropa Timur saja masuk ke kelas ini."},{"type":"exclusion_note","text":"Jangan digunakan untuk karya komprehensif tentang bahasa dan sastra Indo-Eropa Timur dan Celtic; kelaskan di nomor 491."},{"type":"exclusion_note","text":"Jangan digunakan untuk kesusastraan Celtic saja; kelaskan di nomor 891.6."},{"type":"note","text":"Kesusastraan Indo-Iran"}]'::jsonb,
            '[{"file":"Kelas 890-899.pdf","page":1,"raw_title":"891 Kesusastraan Indo-Eropa Timur dan Celtic"},{"file":"Kelas 899.221.pdf","page":1,"raw_title":"891 Kesusastraan Indo-Eropa Timur dan Celtic"}]'::jsonb,
            1,
            'Kesusastraan Indo-Eropa Timur dan Celtic atau kesusastraan Indo-Eropa Timur saja masuk ke kelas ini.
Jangan digunakan untuk karya komprehensif tentang bahasa dan sastra Indo-Eropa Timur dan Celtic; kelaskan di nomor 491.
Jangan digunakan untuk kesusastraan Celtic saja; kelaskan di nomor 891.6.
Kesusastraan Indo-Iran'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '892'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '892',
            'Sastra Afro-Asia',
            NULL,
            '892 Sastra Afro-Asia',
            2,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '800' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kesusastraan Indo-Eropa Timur dan Celtic"},{"type":"note","text":"Sastra Semit masuk ke kelas ini."},{"type":"exclusion_note","text":"Jangan digunakan untuk karya komprehensif tentang bahasa dan sastra Afro-Asia; kelaskan di nomor 492."}]'::jsonb,
            '[{"file":"Kelas 890-899.pdf","page":12,"raw_title":"892 Sastra Afro-Asia"},{"file":"Kelas 899.221.pdf","page":12,"raw_title":"892 Sastra Afro-Asia"}]'::jsonb,
            12,
            'Sastra Semit masuk ke kelas ini.
Jangan digunakan untuk karya komprehensif tentang bahasa dan sastra Afro-Asia; kelaskan di nomor 492.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '893'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '893',
            'Sastra Afro-Asia Non-Semit',
            NULL,
            '893 Sastra Afro-Asia Non-Semit',
            2,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '800' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kesusastraan Indo-Eropa Timur dan Celtic"},{"type":"exclusion_note","text":"Jangan digunakan untuk karya komprehensif tentang bahasa dan sastra Afro-Asia Non-Semit; kelaskan di nomor 493."}]'::jsonb,
            '[{"file":"Kelas 890-899.pdf","page":15,"raw_title":"893 Sastra Afro-Asia Non-Semit"},{"file":"Kelas 899.221.pdf","page":15,"raw_title":"893 Sastra Afro-Asia Non-Semit"}]'::jsonb,
            15,
            'Jangan digunakan untuk karya komprehensif tentang bahasa dan sastra Afro-Asia Non-Semit; kelaskan di nomor 493.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '894.8'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '894.8',
            'Sastra Dravidia',
            NULL,
            '894.8 Sastra Dravidia',
            2,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '800' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kesusastraan Indo-Eropa Timur dan Celtic"},{"type":"note","text":"Tambahkan pada nomor dasar 894.8 notasi dari Tabel 3 ."},{"type":"example","text":"Contoh: puisi Dravidia 894.81, drama Dravidia 894.82, fiksi Dravidia 894.83, esai Dravidia 894.84, pidato Dravidia 894.85, surat-surat"},{"type":"note","text":"Dravidia 894.86, humor dan satire Dravidia 894.87, aneka ragam karya tulis Dravidia 894.88."},{"type":"exclusion_note","text":"Jangan digunakan untuk karya komprehensif tentang bahasa dan sastra Dravidia; kelaskan di nomor 494.8."}]'::jsonb,
            '[{"file":"Kelas 890-899.pdf","page":20,"raw_title":"894.8 Sastra Dravidia"},{"file":"Kelas 899.221.pdf","page":20,"raw_title":"894.8 Sastra Dravidia"}]'::jsonb,
            20,
            'Tambahkan pada nomor dasar 894.8 notasi dari Tabel 3 .
Contoh: puisi Dravidia 894.81, drama Dravidia 894.82, fiksi Dravidia 894.83, esai Dravidia 894.84, pidato Dravidia 894.85, surat-surat
Dravidia 894.86, humor dan satire Dravidia 894.87, aneka ragam karya tulis Dravidia 894.88.
Jangan digunakan untuk karya komprehensif tentang bahasa dan sastra Dravidia; kelaskan di nomor 494.8.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '894.23'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '894.23',
            'Sastra Mongolia',
            NULL,
            '894.23 Sastra Mongolia',
            2,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '800' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kesusastraan Indo-Eropa Timur dan Celtic"},{"type":"note","text":"Tambahkan pada nomor dasar 894.23 notasi dari Tabel 3 ."},{"type":"example","text":"Contoh: puisi Mongolia 894.231, drama Mongolia 894.232, fiksi Mongolia 894.233, esai Mongolia 894.234, pidato Mongolia 894.235,"},{"type":"note","text":"surat-surat Mongolia 894.236, humor dan satire Mongolia 894.237, aneka ragam karya tulis Mongolia 894.238."},{"type":"exclusion_note","text":"Jangan digunakan untuk karya komprehensif tentang bahasa dan sastra Mongolia; kelaskan di nomor 494."}]'::jsonb,
            '[{"file":"Kelas 890-899.pdf","page":17,"raw_title":"894.23 Sastra Mongolia"},{"file":"Kelas 899.221.pdf","page":17,"raw_title":"894.23 Sastra Mongolia"}]'::jsonb,
            17,
            'Tambahkan pada nomor dasar 894.23 notasi dari Tabel 3 .
Contoh: puisi Mongolia 894.231, drama Mongolia 894.232, fiksi Mongolia 894.233, esai Mongolia 894.234, pidato Mongolia 894.235,
surat-surat Mongolia 894.236, humor dan satire Mongolia 894.237, aneka ragam karya tulis Mongolia 894.238.
Jangan digunakan untuk karya komprehensif tentang bahasa dan sastra Mongolia; kelaskan di nomor 494.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '894.35'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '894.35',
            'Sastra Turki, Sastra Ottoman',
            NULL,
            '894.35 Sastra Turki, Sastra Ottoman',
            2,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '800' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kesusastraan Indo-Eropa Timur dan Celtic"},{"type":"note","text":"Tambahkan pada nomor dasar 894.35 notasi dari Tabel 3 ."},{"type":"example","text":"Contoh: puisi Turki 894.351, drama Turki 894.352, fiksi Turki 894.353, esai Turki 894.354, pidato Turki 894.355, surat-surat Turki"},{"type":"note","text":"894.356, humor dan satire Turki 894.357, aneka ragam karya tulis Turki 894.358."},{"type":"exclusion_note","text":"Jangan digunakan untuk karya komprehensif tentang bahasa dan sastra Turki, karya komprehensif tentang bahasa dan sastra Ottoman;"},{"type":"scope_note","text":"kelaskan di nomor 494.35."}]'::jsonb,
            '[{"file":"Kelas 890-899.pdf","page":18,"raw_title":"894.35 Sastra Turki, Sastra Ottoman"},{"file":"Kelas 899.221.pdf","page":18,"raw_title":"894.35 Sastra Turki, Sastra Ottoman"}]'::jsonb,
            18,
            'Tambahkan pada nomor dasar 894.35 notasi dari Tabel 3 .
Contoh: puisi Turki 894.351, drama Turki 894.352, fiksi Turki 894.353, esai Turki 894.354, pidato Turki 894.355, surat-surat Turki
894.356, humor dan satire Turki 894.357, aneka ragam karya tulis Turki 894.358.
Jangan digunakan untuk karya komprehensif tentang bahasa dan sastra Turki, karya komprehensif tentang bahasa dan sastra Ottoman;
kelaskan di nomor 494.35.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '894.323'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '894.323',
            'Sastra Uighur',
            NULL,
            '894.323 Sastra Uighur',
            2,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '800' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kesusastraan Indo-Eropa Timur dan Celtic"},{"type":"note","text":"Tambahkan pada nomor dasar 894.323 notasi dari Tabel 3 ."},{"type":"example","text":"Contoh: puisi Uighur 894.3231, drama Uighur 894.3232, fiksi Uighur 894.3233, esai Uighur 894.3234, pidato Uighur 894.3235, surat-"},{"type":"note","text":"surat Uighur 894.3236, humor dan satire Uighur 894.3237, aneka ragam karya tulis Uighur 894.3238."},{"type":"exclusion_note","text":"Jangan digunakan untuk karya komprehensif tentang bahasa dan sastra Uighur; kelaskan di nomor 494.323."}]'::jsonb,
            '[{"file":"Kelas 890-899.pdf","page":17,"raw_title":"894.323 Sastra Uighur"},{"file":"Kelas 899.221.pdf","page":17,"raw_title":"894.323 Sastra Uighur"}]'::jsonb,
            17,
            'Tambahkan pada nomor dasar 894.323 notasi dari Tabel 3 .
Contoh: puisi Uighur 894.3231, drama Uighur 894.3232, fiksi Uighur 894.3233, esai Uighur 894.3234, pidato Uighur 894.3235, surat-
surat Uighur 894.3236, humor dan satire Uighur 894.3237, aneka ragam karya tulis Uighur 894.3238.
Jangan digunakan untuk karya komprehensif tentang bahasa dan sastra Uighur; kelaskan di nomor 494.323.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '894.325'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '894.325',
            'Sastra Uzbek',
            NULL,
            '894.325 Sastra Uzbek',
            2,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '800' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kesusastraan Indo-Eropa Timur dan Celtic"},{"type":"note","text":"Tambahkan pada nomor dasar 894.325 notasi dari Tabel 3 ."},{"type":"example","text":"Contoh: puisi Uzbek 894.3251, drama Uzbek 894.3252, fiksi Uzbek 894.3253, esai Uzbek 894.3254, pidato Uzbek 894.3255, surat-"},{"type":"note","text":"surat Uzbek 894.3256, humor dan satire Uzbek 894.3257, aneka ragam karya tulis Uzbek 894.3258."},{"type":"exclusion_note","text":"Jangan digunakan untuk karya komprehensif tentang bahasa dan sastra Uzbek; kelaskan di nomor 494.325."}]'::jsonb,
            '[{"file":"Kelas 890-899.pdf","page":17,"raw_title":"894.325 Sastra Uzbek"},{"file":"Kelas 899.221.pdf","page":17,"raw_title":"894.325 Sastra Uzbek"}]'::jsonb,
            17,
            'Tambahkan pada nomor dasar 894.325 notasi dari Tabel 3 .
Contoh: puisi Uzbek 894.3251, drama Uzbek 894.3252, fiksi Uzbek 894.3253, esai Uzbek 894.3254, pidato Uzbek 894.3255, surat-
surat Uzbek 894.3256, humor dan satire Uzbek 894.3257, aneka ragam karya tulis Uzbek 894.3258.
Jangan digunakan untuk karya komprehensif tentang bahasa dan sastra Uzbek; kelaskan di nomor 494.325.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '894.345'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '894.345',
            'Sastra Kazakh',
            NULL,
            '894.345 Sastra Kazakh',
            2,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '800' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kesusastraan Indo-Eropa Timur dan Celtic"},{"type":"note","text":"Tambahkan pada nomor dasar 894.345 notasi dari Tabel 3 ."},{"type":"example","text":"Contoh: puisi Kazakh 894.3451, drama Kazakh 894.3452, fiksi Kazakh 894.3453, esai Kazakh 894.3454, pidato Kazakh 894.3455,"},{"type":"note","text":"surat-surat Kazakh 894.3456, humor dan satire Kazakh 894.3457, aneka ragam karya tulis Kazakh 894.3458."},{"type":"exclusion_note","text":"Jangan digunakan untuk karya komprehensif tentang bahasa dan sastra Kazakh; kelaskan di nomor 494.345."}]'::jsonb,
            '[{"file":"Kelas 890-899.pdf","page":18,"raw_title":"894.345 Sastra Kazakh"},{"file":"Kelas 899.221.pdf","page":18,"raw_title":"894.345 Sastra Kazakh"}]'::jsonb,
            18,
            'Tambahkan pada nomor dasar 894.345 notasi dari Tabel 3 .
Contoh: puisi Kazakh 894.3451, drama Kazakh 894.3452, fiksi Kazakh 894.3453, esai Kazakh 894.3454, pidato Kazakh 894.3455,
surat-surat Kazakh 894.3456, humor dan satire Kazakh 894.3457, aneka ragam karya tulis Kazakh 894.3458.
Jangan digunakan untuk karya komprehensif tentang bahasa dan sastra Kazakh; kelaskan di nomor 494.345.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '894.347'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '894.347',
            'Sastra Kyrgyz',
            NULL,
            '894.347 Sastra Kyrgyz',
            2,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '800' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kesusastraan Indo-Eropa Timur dan Celtic"},{"type":"note","text":"Tambahkan pada nomor dasar 894.347 notasi dari Tabel 3 ."},{"type":"example","text":"Contoh: puisi Kyrgyz 894.3471, drama Kyrgyz 894.3472, fiksi Kyrgyz 894.3473, esai Kyrgyz 894.3474, pidato Kyrgyz 894.3475, surat-"},{"type":"note","text":"surat Kyrgyz 894.3476, humor dan satire Kyrgyz 894.3477, aneka ragam karya tulis Kyrgyz 894.3478."},{"type":"exclusion_note","text":"Jangan digunakan untuk karya komprehensif tentang bahasa dan sastra Kyrgyz; kelaskan di nomor 494.347."}]'::jsonb,
            '[{"file":"Kelas 890-899.pdf","page":18,"raw_title":"894.347 Sastra Kyrgyz"},{"file":"Kelas 899.221.pdf","page":18,"raw_title":"894.347 Sastra Kyrgyz"}]'::jsonb,
            18,
            'Tambahkan pada nomor dasar 894.347 notasi dari Tabel 3 .
Contoh: puisi Kyrgyz 894.3471, drama Kyrgyz 894.3472, fiksi Kyrgyz 894.3473, esai Kyrgyz 894.3474, pidato Kyrgyz 894.3475, surat-
surat Kyrgyz 894.3476, humor dan satire Kyrgyz 894.3477, aneka ragam karya tulis Kyrgyz 894.3478.
Jangan digunakan untuk karya komprehensif tentang bahasa dan sastra Kyrgyz; kelaskan di nomor 494.347.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '894.361'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '894.361',
            'Sastra Azerbaijan',
            NULL,
            '894.361 Sastra Azerbaijan',
            2,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '800' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kesusastraan Indo-Eropa Timur dan Celtic"},{"type":"note","text":"Tambahkan pada nomor dasar 894.361 notasi dari Tabel 3 ."},{"type":"example","text":"Contoh: puisi Azerbaijan 894.3611, drama Azerbaijan 894.3612, fiksi Azerbaijan 894.3613, esai Azerbaijan 894.3614, pidato Azerbaijan"},{"type":"note","text":"894.3615, surat-surat Azerbaijan 894.3616, humor dan satire Azerbaijan 894.3617, aneka ragam karya tulis Azerbaijan 894.3618."},{"type":"exclusion_note","text":"Jangan digunakan untuk karya komprehensif tentang bahasa dan sastra Azerbaijan; kelaskan di nomor 494.361."}]'::jsonb,
            '[{"file":"Kelas 890-899.pdf","page":18,"raw_title":"894.361 Sastra Azerbaijan"},{"file":"Kelas 899.221.pdf","page":18,"raw_title":"894.361 Sastra Azerbaijan"}]'::jsonb,
            18,
            'Tambahkan pada nomor dasar 894.361 notasi dari Tabel 3 .
Contoh: puisi Azerbaijan 894.3611, drama Azerbaijan 894.3612, fiksi Azerbaijan 894.3613, esai Azerbaijan 894.3614, pidato Azerbaijan
894.3615, surat-surat Azerbaijan 894.3616, humor dan satire Azerbaijan 894.3617, aneka ragam karya tulis Azerbaijan 894.3618.
Jangan digunakan untuk karya komprehensif tentang bahasa dan sastra Azerbaijan; kelaskan di nomor 494.361.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '894.364'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '894.364',
            'Sastra Turkmen',
            NULL,
            '894.364 Sastra Turkmen',
            2,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '800' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kesusastraan Indo-Eropa Timur dan Celtic"},{"type":"note","text":"Tambahkan pada nomor dasar 894.364 notasi dari Tabel 3 ."},{"type":"example","text":"Contoh: puisi Turkmen 894.3641, drama Turkmen 894.3642, fiksi Turkmen 894.3643, esai Turkmen 894.3644, pidato Turkmen"},{"type":"note","text":"894.3645, surat-surat Turkmen 894.3646, humor dan satire Turkmen 894.3647, aneka ragam karya tulis Turkmen 894.3648."},{"type":"exclusion_note","text":"Jangan digunakan untuk karya komprehensif tentang bahasa dan sastra Turkmen; kelaskan di nomor 494.364."}]'::jsonb,
            '[{"file":"Kelas 890-899.pdf","page":19,"raw_title":"894.364 Sastra Turkmen"},{"file":"Kelas 899.221.pdf","page":19,"raw_title":"894.364 Sastra Turkmen"}]'::jsonb,
            19,
            'Tambahkan pada nomor dasar 894.364 notasi dari Tabel 3 .
Contoh: puisi Turkmen 894.3641, drama Turkmen 894.3642, fiksi Turkmen 894.3643, esai Turkmen 894.3644, pidato Turkmen
894.3645, surat-surat Turkmen 894.3646, humor dan satire Turkmen 894.3647, aneka ragam karya tulis Turkmen 894.3648.
Jangan digunakan untuk karya komprehensif tentang bahasa dan sastra Turkmen; kelaskan di nomor 494.364.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '894.367'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '894.367',
            'Sastra Tatar',
            NULL,
            '894.367 Sastra Tatar',
            2,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '800' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kesusastraan Indo-Eropa Timur dan Celtic"},{"type":"note","text":"Tambahkan pada nomor dasar 894.367 notasi dari Tabel 3 ."},{"type":"example","text":"Contoh: puisi Tatar 894.3671, drama Tatar 894.3672, fiksi Tatar 894.3673, esai Tatar 894.3674, pidato Tatar 894.3675, surat-surat Tatar"},{"type":"note","text":"894.3676, humor dan satire Tatar 894.3677, aneka ragam karya tulis Tatar 894.3678."},{"type":"exclusion_note","text":"Jangan digunakan untuk karya komprehensif tentang bahasa dan sastra Tatar; kelaskan di nomor 494.367."}]'::jsonb,
            '[{"file":"Kelas 890-899.pdf","page":19,"raw_title":"894.367 Sastra Tatar"},{"file":"Kelas 899.221.pdf","page":19,"raw_title":"894.367 Sastra Tatar"}]'::jsonb,
            19,
            'Tambahkan pada nomor dasar 894.367 notasi dari Tabel 3 .
Contoh: puisi Tatar 894.3671, drama Tatar 894.3672, fiksi Tatar 894.3673, esai Tatar 894.3674, pidato Tatar 894.3675, surat-surat Tatar
894.3676, humor dan satire Tatar 894.3677, aneka ragam karya tulis Tatar 894.3678.
Jangan digunakan untuk karya komprehensif tentang bahasa dan sastra Tatar; kelaskan di nomor 494.367.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '894.511'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '894.511',
            'Sastra Hungaria, Sastra Magyar',
            NULL,
            '894.511 Sastra Hungaria, Sastra Magyar',
            2,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '800' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kesusastraan Indo-Eropa Timur dan Celtic"},{"type":"note","text":"Tambahkan pada nomor dasar 894.511 notasi dari Tabel 3 ."},{"type":"example","text":"Contoh: puisi Hungaria dan Magyar 894.5111, drama Hungaria dan Magyar 894.5112, fiksi Hungaria dan Magyar 894.5113, esai"},{"type":"note","text":"Hungaria dan Magyar 894.5114, pidato Hungaria dan Magyar 894.5115, surat-surat Hungaria dan Magyar 894.5116, humor dan satire"},{"type":"note","text":"Hungaria dan Magyar 894.5117, aneka ragam karya tulis Hungaria dan Magyar 894.5118."},{"type":"exclusion_note","text":"Jangan digunakan untuk karya komprehensif tentang bahasa dan sastra Magyar; kelaskan di nomor 494.511."}]'::jsonb,
            '[{"file":"Kelas 890-899.pdf","page":19,"raw_title":"894.511 Sastra Hungaria, Sastra Magyar"},{"file":"Kelas 899.221.pdf","page":19,"raw_title":"894.511 Sastra Hungaria, Sastra Magyar"}]'::jsonb,
            19,
            'Tambahkan pada nomor dasar 894.511 notasi dari Tabel 3 .
Contoh: puisi Hungaria dan Magyar 894.5111, drama Hungaria dan Magyar 894.5112, fiksi Hungaria dan Magyar 894.5113, esai
Hungaria dan Magyar 894.5114, pidato Hungaria dan Magyar 894.5115, surat-surat Hungaria dan Magyar 894.5116, humor dan satire
Hungaria dan Magyar 894.5117, aneka ragam karya tulis Hungaria dan Magyar 894.5118.
Jangan digunakan untuk karya komprehensif tentang bahasa dan sastra Magyar; kelaskan di nomor 494.511.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '894.541'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '894.541',
            'Sastra Finlandia',
            NULL,
            '894.541 Sastra Finlandia',
            2,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '800' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kesusastraan Indo-Eropa Timur dan Celtic"},{"type":"note","text":"Tambahkan pada nomor dasar 894.541 notasi dari Tabel 3 ."},{"type":"example","text":"Contoh: puisi Finlandia 894.5411, drama Finlandia 894.5412, fiksi Finlandia 894.5413, esai Finlandia 894.5414, pidato Finlandia"},{"type":"note","text":"894.5415, surat-surat Finlandia 894.5416, humor dan satire Finlandia 894.5417, aneka ragam karya tulis Finlandia 894.5418."},{"type":"exclusion_note","text":"Jangan digunakan untuk karya komprehensif tentang bahasa dan sastra Finlandia; kelaskan di nomor 494.541."}]'::jsonb,
            '[{"file":"Kelas 890-899.pdf","page":19,"raw_title":"894.541 Sastra Finlandia"},{"file":"Kelas 899.221.pdf","page":19,"raw_title":"894.541 Sastra Finlandia"}]'::jsonb,
            19,
            'Tambahkan pada nomor dasar 894.541 notasi dari Tabel 3 .
Contoh: puisi Finlandia 894.5411, drama Finlandia 894.5412, fiksi Finlandia 894.5413, esai Finlandia 894.5414, pidato Finlandia
894.5415, surat-surat Finlandia 894.5416, humor dan satire Finlandia 894.5417, aneka ragam karya tulis Finlandia 894.5418.
Jangan digunakan untuk karya komprehensif tentang bahasa dan sastra Finlandia; kelaskan di nomor 494.541.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '894.545'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '894.545',
            'Sastra Estonia',
            NULL,
            '894.545 Sastra Estonia',
            2,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '800' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kesusastraan Indo-Eropa Timur dan Celtic"},{"type":"note","text":"Tambahkan pada nomor dasar 894.545 notasi dari Tabel 3 ."},{"type":"example","text":"Contoh: puisi Estonia 894.5451, drama Estonia 894.5452, fiksi Estonia 894.5453, esai Estonia 894.5454, pidato Estonia 894.5455,"},{"type":"note","text":"surat-surat Estonia 894.5456, humor dan satire Estonia 894.5457, aneka ragam karya tulis Estonia 894.5458."},{"type":"exclusion_note","text":"Jangan digunakan untuk karya komprehensif tentang bahasa dan sastra Estonia; kelaskan di nomor 494.545."}]'::jsonb,
            '[{"file":"Kelas 890-899.pdf","page":19,"raw_title":"894.545 Sastra Estonia"},{"file":"Kelas 899.221.pdf","page":19,"raw_title":"894.545 Sastra Estonia"}]'::jsonb,
            19,
            'Tambahkan pada nomor dasar 894.545 notasi dari Tabel 3 .
Contoh: puisi Estonia 894.5451, drama Estonia 894.5452, fiksi Estonia 894.5453, esai Estonia 894.5454, pidato Estonia 894.5455,
surat-surat Estonia 894.5456, humor dan satire Estonia 894.5457, aneka ragam karya tulis Estonia 894.5458.
Jangan digunakan untuk karya komprehensif tentang bahasa dan sastra Estonia; kelaskan di nomor 494.545.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '891.1'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '891.1',
            'Kesusastraan Indo-Iran',
            NULL,
            '891.1 Kesusastraan Indo-Iran',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '891' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kesusastraan Indo-Eropa Timur dan Celtic"},{"type":"exclusion_note","text":"Jangan digunakan untuk karya komprehensif tentang bahasa dan sastra Indo-Iran; kelaskan di nomor 491.1."}]'::jsonb,
            '[{"file":"Kelas 890-899.pdf","page":1,"raw_title":"891.1 Kesusastraan Indo-Iran"},{"file":"Kelas 899.221.pdf","page":1,"raw_title":"891.1 Kesusastraan Indo-Iran"}]'::jsonb,
            1,
            'Jangan digunakan untuk karya komprehensif tentang bahasa dan sastra Indo-Iran; kelaskan di nomor 491.1.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '891.2'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '891.2',
            'Sastra Sansekerta',
            NULL,
            '891.2 Sastra Sansekerta',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '891' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kesusastraan Indo-Eropa Timur dan Celtic"},{"type":"note","text":"Sastra Sansekerta Kuno masuk ke kelas ini."},{"type":"note","text":"Tambahkan pada nomor dasar 891.2 notasi dari Tabel 3 ."},{"type":"example","text":"Contoh: puisi Sansekerta 891.21, drama Sansekerta 891.22, fiksi Sansekerta 891.23, esai Sansekerta 891.24, pidato Sansekerta"},{"type":"note","text":"891.25, surat-surat Sansekerta 891.26, humor dan satire Sansekerta 891.27, aneka ragam karya tulis Sansekerta 891.28."},{"type":"exclusion_note","text":"Jangan digunakan untuk karya komprehensif tentang bahasa dan sastra Sansekerta; kelaskan di nomor 491.2."}]'::jsonb,
            '[{"file":"Kelas 890-899.pdf","page":1,"raw_title":"891.2 Sastra Sansekerta"},{"file":"Kelas 899.221.pdf","page":1,"raw_title":"891.2 Sastra Sansekerta"}]'::jsonb,
            1,
            'Sastra Sansekerta Kuno masuk ke kelas ini.
Tambahkan pada nomor dasar 891.2 notasi dari Tabel 3 .
Contoh: puisi Sansekerta 891.21, drama Sansekerta 891.22, fiksi Sansekerta 891.23, esai Sansekerta 891.24, pidato Sansekerta
891.25, surat-surat Sansekerta 891.26, humor dan satire Sansekerta 891.27, aneka ragam karya tulis Sansekerta 891.28.
Jangan digunakan untuk karya komprehensif tentang bahasa dan sastra Sansekerta; kelaskan di nomor 491.2.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '891.3'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '891.3',
            'Sastra Indo-Arya, Sastra India Pertengahan',
            NULL,
            '891.3 Sastra Indo-Arya, Sastra India Pertengahan',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '891' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kesusastraan Indo-Eropa Timur dan Celtic"},{"type":"note","text":"Karya komprehensif tentang sastra Prakrit, karya komprehensif tentang sastra Pali masuk ke kelas ini."},{"type":"note","text":"Tambahkan pada nomor dasar 891.3 notasi dari Tabel 3 ."},{"type":"example","text":"Contoh: puisi India Pertengahan 891.31, drama India Pertengahan 891.32, fiksi India Pertengahan 891.33, esai India Pertengahan"},{"type":"note","text":"891.34, pidato India Pertengahan 891.35, surat-surat India Pertengahan 891.36, humor dan satire India Pertengahan 891.37, aneka"},{"type":"note","text":"ragam karya tulis India Pertengahan 891.38."},{"type":"exclusion_note","text":"Jangan digunakan untuk sastra India berbahasa Inggris; kelaskan di nomor 828.9935 atau nomor opsional In820."},{"type":"exclusion_note","text":"Jangan digunakan untuk karya komprehensif tentang bahasa dan sastra Indo-Arya, karya komprehensif tentang bahasa dan sastra"},{"type":"note","text":"India Pertengahan; kelaskan di nomor 491.3."}]'::jsonb,
            '[{"file":"Kelas 890-899.pdf","page":2,"raw_title":"891.3 Sastra Indo-Arya, Sastra India Pertengahan"},{"file":"Kelas 899.221.pdf","page":2,"raw_title":"891.3 Sastra Indo-Arya, Sastra India Pertengahan"}]'::jsonb,
            2,
            'Karya komprehensif tentang sastra Prakrit, karya komprehensif tentang sastra Pali masuk ke kelas ini.
Tambahkan pada nomor dasar 891.3 notasi dari Tabel 3 .
Contoh: puisi India Pertengahan 891.31, drama India Pertengahan 891.32, fiksi India Pertengahan 891.33, esai India Pertengahan
891.34, pidato India Pertengahan 891.35, surat-surat India Pertengahan 891.36, humor dan satire India Pertengahan 891.37, aneka
ragam karya tulis India Pertengahan 891.38.
Jangan digunakan untuk sastra India berbahasa Inggris; kelaskan di nomor 828.9935 atau nomor opsional In820.
Jangan digunakan untuk karya komprehensif tentang bahasa dan sastra Indo-Arya, karya komprehensif tentang bahasa dan sastra
India Pertengahan; kelaskan di nomor 491.3.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '891.4'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '891.4',
            'Sastra Indo-Arya Modern, Sastra India Modern',
            NULL,
            '891.4 Sastra Indo-Arya Modern, Sastra India Modern',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '891' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kesusastraan Indo-Eropa Timur dan Celtic"},{"type":"note","text":"Sastra Prakrit Modern Sindhi dan Lahnda masuk ke kelas ini."},{"type":"note","text":"Tambahkan pada nomor dasar 891.4 notasi dari Tabel 3 ."},{"type":"example","text":"Contoh: puisi Indo-Arya Modern dan India Modern 891.41, drama Indo-Arya Modern dan India Modern 891.42, fiksi Indo-Arya Modern"},{"type":"note","text":"dan India Modern 891.43, esai Indo-Arya Modern dan India Modern 891.44, pidato Indo-Arya Modern dan India Modern 891.45, surat-"},{"type":"note","text":"surat Indo-Arya Modern dan India Modern 891.46, humor dan satire Indo-Arya Modern dan India Modern 891.47, aneka ragam karya"},{"type":"note","text":"tulis Indo-Arya Modern dan India Modern 891.48."},{"type":"exclusion_note","text":"Jangan digunakan untuk sastra India berbahasa Inggris; kelaskan di nomor 828.9935 atau nomor opsional In820."},{"type":"exclusion_note","text":"Jangan digunakan untuk karya komprehensif tentang bahasa dan sastra Indo-Arya Modern, karya komprehensif tentang bahasa dan"},{"type":"note","text":"sastra India Modern; kelaskan di nomor 491.4."}]'::jsonb,
            '[{"file":"Kelas 890-899.pdf","page":2,"raw_title":"891.4 Sastra Indo-Arya Modern, Sastra India Modern"},{"file":"Kelas 899.221.pdf","page":2,"raw_title":"891.4 Sastra Indo-Arya Modern, Sastra India Modern"}]'::jsonb,
            2,
            'Sastra Prakrit Modern Sindhi dan Lahnda masuk ke kelas ini.
Tambahkan pada nomor dasar 891.4 notasi dari Tabel 3 .
Contoh: puisi Indo-Arya Modern dan India Modern 891.41, drama Indo-Arya Modern dan India Modern 891.42, fiksi Indo-Arya Modern
dan India Modern 891.43, esai Indo-Arya Modern dan India Modern 891.44, pidato Indo-Arya Modern dan India Modern 891.45, surat-
surat Indo-Arya Modern dan India Modern 891.46, humor dan satire Indo-Arya Modern dan India Modern 891.47, aneka ragam karya
tulis Indo-Arya Modern dan India Modern 891.48.
Jangan digunakan untuk sastra India berbahasa Inggris; kelaskan di nomor 828.9935 atau nomor opsional In820.
Jangan digunakan untuk karya komprehensif tentang bahasa dan sastra Indo-Arya Modern, karya komprehensif tentang bahasa dan
sastra India Modern; kelaskan di nomor 491.4.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '891.5'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '891.5',
            'Sastra Iran',
            NULL,
            '891.5 Sastra Iran',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '891' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kesusastraan Indo-Eropa Timur dan Celtic"},{"type":"exclusion_note","text":"Jangan digunakan untuk karya komprehensif tentang bahasa dan sastra Iran; kelaskan di nomor 491.5."}]'::jsonb,
            '[{"file":"Kelas 890-899.pdf","page":5,"raw_title":"891.5 Sastra Iran"},{"file":"Kelas 899.221.pdf","page":5,"raw_title":"891.5 Sastra Iran"}]'::jsonb,
            5,
            'Jangan digunakan untuk karya komprehensif tentang bahasa dan sastra Iran; kelaskan di nomor 491.5.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '891.6'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '891.6',
            'Sastra Celtic',
            NULL,
            '891.6 Sastra Celtic',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '891' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kesusastraan Indo-Eropa Timur dan Celtic"},{"type":"note","text":"Tambahkan pada nomor dasar 891.6 notasi dari Tabel 3 ."},{"type":"example","text":"Contoh: puisi Celtic 891.61, drama Celtic 891.62, fiksi Celtic 891.63, esai Celtic 891.64, pidato Celtic 891.65, surat-surat Celtic 891.66,"},{"type":"note","text":"humor dan satire Celtic 891.67, aneka ragam karya tulis Celtic 891.68."},{"type":"exclusion_note","text":"Jangan digunakan untuk karya komprehensif tentang bahasa dan sastra Celtic; kelaskan di nomor 491.6."}]'::jsonb,
            '[{"file":"Kelas 890-899.pdf","page":6,"raw_title":"891.6 Sastra Celtic"},{"file":"Kelas 899.221.pdf","page":6,"raw_title":"891.6 Sastra Celtic"}]'::jsonb,
            6,
            'Tambahkan pada nomor dasar 891.6 notasi dari Tabel 3 .
Contoh: puisi Celtic 891.61, drama Celtic 891.62, fiksi Celtic 891.63, esai Celtic 891.64, pidato Celtic 891.65, surat-surat Celtic 891.66,
humor dan satire Celtic 891.67, aneka ragam karya tulis Celtic 891.68.
Jangan digunakan untuk karya komprehensif tentang bahasa dan sastra Celtic; kelaskan di nomor 491.6.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '891.7'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '891.7',
            'Sastra Rusia dan Sastra Slav Timur',
            NULL,
            '891.7 Sastra Rusia dan Sastra Slav Timur',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '891' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kesusastraan Indo-Eropa Timur dan Celtic"},{"type":"note","text":"Karya komprehensif tentang sastra Rusia masuk ke kelas ini."},{"type":"exclusion_note","text":"Jangan digunakan untuk karya komprehensif tentang bahasa dan sastra Rusia, karya komprehensif tentang bahasa dan sastra Slav"},{"type":"note","text":"Timur; kelaskan di nomor 491.7."}]'::jsonb,
            '[{"file":"Kelas 890-899.pdf","page":8,"raw_title":"891.7 Sastra Rusia dan Sastra Slav Timur"},{"file":"Kelas 899.221.pdf","page":8,"raw_title":"891.7 Sastra Rusia dan Sastra Slav Timur"}]'::jsonb,
            8,
            'Karya komprehensif tentang sastra Rusia masuk ke kelas ini.
Jangan digunakan untuk karya komprehensif tentang bahasa dan sastra Rusia, karya komprehensif tentang bahasa dan sastra Slav
Timur; kelaskan di nomor 491.7.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '891.8'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '891.8',
            'Sastra Slavia, Slavonik',
            NULL,
            '891.8 Sastra Slavia, Slavonik',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '891' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kesusastraan Indo-Eropa Timur dan Celtic"},{"type":"exclusion_note","text":"Jangan digunakan untuk karya komprehensif tentang bahasa dan sastra Slavia; kelaskan di nomor 491.8."}]'::jsonb,
            '[{"file":"Kelas 890-899.pdf","page":9,"raw_title":"891.8 Sastra Slavia, Slavonik"},{"file":"Kelas 899.221.pdf","page":9,"raw_title":"891.8 Sastra Slavia, Slavonik"}]'::jsonb,
            9,
            'Jangan digunakan untuk karya komprehensif tentang bahasa dan sastra Slavia; kelaskan di nomor 491.8.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '891.9'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '891.9',
            'Sastra Baltik',
            NULL,
            '891.9 Sastra Baltik',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '891' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kesusastraan Indo-Eropa Timur dan Celtic"},{"type":"exclusion_note","text":"Jangan digunakan untuk karya komprehensif tentang bahasa dan sastra Baltik; kelaskan di nomor 491.9."}]'::jsonb,
            '[{"file":"Kelas 890-899.pdf","page":11,"raw_title":"891.9 Sastra Baltik"},{"file":"Kelas 899.221.pdf","page":11,"raw_title":"891.9 Sastra Baltik"}]'::jsonb,
            11,
            'Jangan digunakan untuk karya komprehensif tentang bahasa dan sastra Baltik; kelaskan di nomor 491.9.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '891.71 - 891.78'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '891.71 - 891.78',
            'Subdivisi Sastra Rusia',
            NULL,
            '891.71 - 891.78 Subdivisi Sastra Rusia',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '891' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'number_range',
            'verified',
            'pending',
            TRUE,
            FALSE,
            '[{"type":"group_header","text":"Kesusastraan Indo-Eropa Timur dan Celtic"},{"type":"note","text":"Tambahkan pada nomor dasar 891.7 notasi 1 - 8 dari Tabel 3 ."},{"type":"example","text":"Contoh: puisi Rusia 891.71, drama Rusia 891.72, fiksi Rusia 891.73, esai Rusia 891.74, pidato Rusia 891.75, surat-surat Rusia 891.76,"},{"type":"note","text":"humor dan satire Rusia 891.77, aneka ragam karya tulis Rusia 891.78."}]'::jsonb,
            '[{"file":"Kelas 890-899.pdf","page":8,"raw_title":"891.71 - 891.78 Subdivisi Sastra Rusia"},{"file":"Kelas 899.221.pdf","page":8,"raw_title":"891.71 - 891.78 Subdivisi Sastra Rusia"}]'::jsonb,
            8,
            'Tambahkan pada nomor dasar 891.7 notasi 1 - 8 dari Tabel 3 .
Contoh: puisi Rusia 891.71, drama Rusia 891.72, fiksi Rusia 891.73, esai Rusia 891.74, pidato Rusia 891.75, surat-surat Rusia 891.76,
humor dan satire Rusia 891.77, aneka ragam karya tulis Rusia 891.78.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '891.431 - 891.438'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '891.431 - 891.438',
            'Subdivisi Sastra Hindi',
            NULL,
            '891.431 - 891.438 Subdivisi Sastra Hindi',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '891' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'number_range',
            'verified',
            'pending',
            TRUE,
            FALSE,
            '[{"type":"group_header","text":"Kesusastraan Indo-Eropa Timur dan Celtic"},{"type":"note","text":"Tambahkan pada nomor dasar 891.43 notasi 1 - 8 dari Tabel 3 ."},{"type":"example","text":"Contoh: puisi Hindi 891.431, drama Hindi 891.432, fiksi Hindi 891.433, esai Hindi 891.434, pidato Hindi 891.435, surat-surat Hindi"},{"type":"note","text":"891.436, humor dan satire Hindi 891.437, aneka ragam karya tulis Hindi 891.438."}]'::jsonb,
            '[{"file":"Kelas 890-899.pdf","page":3,"raw_title":"891.431 - 891.438 Subdivisi Sastra Hindi"},{"file":"Kelas 899.221.pdf","page":3,"raw_title":"891.431 - 891.438 Subdivisi Sastra Hindi"}]'::jsonb,
            3,
            'Tambahkan pada nomor dasar 891.43 notasi 1 - 8 dari Tabel 3 .
Contoh: puisi Hindi 891.431, drama Hindi 891.432, fiksi Hindi 891.433, esai Hindi 891.434, pidato Hindi 891.435, surat-surat Hindi
891.436, humor dan satire Hindi 891.437, aneka ragam karya tulis Hindi 891.438.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '891.701 - 891.709'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '891.701 - 891.709',
            'Subdivisi Standar untuk Sastra Rusia',
            NULL,
            '891.701 - 891.709 Subdivisi Standar untuk Sastra Rusia',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '891' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'number_range',
            'verified',
            'pending',
            TRUE,
            FALSE,
            '[{"type":"group_header","text":"Kesusastraan Indo-Eropa Timur dan Celtic"},{"type":"note","text":"Tambahkan pada nomor dasar 891.7 notasi subdivisi standar 01 - 09 dari Tabel 3 ."},{"type":"example","text":"Contoh: koleksi sastra Rusia 891.708."}]'::jsonb,
            '[{"file":"Kelas 890-899.pdf","page":8,"raw_title":"891.701 - 891.709 Subdivisi Standar untuk Sastra Rusia"},{"file":"Kelas 899.221.pdf","page":8,"raw_title":"891.701 - 891.709 Subdivisi Standar untuk Sastra Rusia"}]'::jsonb,
            8,
            'Tambahkan pada nomor dasar 891.7 notasi subdivisi standar 01 - 09 dari Tabel 3 .
Contoh: koleksi sastra Rusia 891.708.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '891.791 - 891.798'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '891.791 - 891.798',
            'Subdivisi Sastra Ukraina',
            NULL,
            '891.791 - 891.798 Subdivisi Sastra Ukraina',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '891' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'number_range',
            'verified',
            'pending',
            TRUE,
            FALSE,
            '[{"type":"group_header","text":"Kesusastraan Indo-Eropa Timur dan Celtic"},{"type":"note","text":"Tambahkan pada nomor dasar 891.79 notasi 1 - 8 dari Tabel 3 ."},{"type":"example","text":"Contoh: puisi Ukraina 891.791, drama Ukraina 891.792, fiksi Ukraina 891.793, esai Ukraina 891.794, pidato Ukraina 891.795, surat-"},{"type":"note","text":"surat Ukraina 891.796, humor dan satire Ukraina 891.797, aneka ragam karya tulis Ukraina 891.798."}]'::jsonb,
            '[{"file":"Kelas 890-899.pdf","page":9,"raw_title":"891.791 - 891.798 Subdivisi Sastra Ukraina"},{"file":"Kelas 899.221.pdf","page":9,"raw_title":"891.791 - 891.798 Subdivisi Sastra Ukraina"}]'::jsonb,
            9,
            'Tambahkan pada nomor dasar 891.79 notasi 1 - 8 dari Tabel 3 .
Contoh: puisi Ukraina 891.791, drama Ukraina 891.792, fiksi Ukraina 891.793, esai Ukraina 891.794, pidato Ukraina 891.795, surat-
surat Ukraina 891.796, humor dan satire Ukraina 891.797, aneka ragam karya tulis Ukraina 891.798.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '891.4301 - 891.4309'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '891.4301 - 891.4309',
            'Subdivisi Standar untuk Sastra Hindi Barat',
            NULL,
            '891.4301 - 891.4309 Subdivisi Standar untuk Sastra Hindi Barat',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '891' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'number_range',
            'verified',
            'pending',
            TRUE,
            FALSE,
            '[{"type":"group_header","text":"Kesusastraan Indo-Eropa Timur dan Celtic"},{"type":"note","text":"Tambahkan pada nomor dasar 891.43 notasi subdivisi standar 01 - 09 dari Tabel 3 ."},{"type":"example","text":"Contoh: koleksi sastra Hindi 891.4308."}]'::jsonb,
            '[{"file":"Kelas 890-899.pdf","page":3,"raw_title":"891.4301 - 891.4309 Subdivisi Standar untuk Sastra Hindi Barat"},{"file":"Kelas 899.221.pdf","page":3,"raw_title":"891.4301 - 891.4309 Subdivisi Standar untuk Sastra Hindi Barat"}]'::jsonb,
            3,
            'Tambahkan pada nomor dasar 891.43 notasi subdivisi standar 01 - 09 dari Tabel 3 .
Contoh: koleksi sastra Hindi 891.4308.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '891.7901 - 891.7909'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '891.7901 - 891.7909',
            'Subdivisi Standar untuk Sastra Ukraina',
            NULL,
            '891.7901 - 891.7909 Subdivisi Standar untuk Sastra Ukraina',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '891' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'number_range',
            'verified',
            'pending',
            TRUE,
            FALSE,
            '[{"type":"group_header","text":"Kesusastraan Indo-Eropa Timur dan Celtic"},{"type":"note","text":"Tambahkan pada nomor dasar 891.79 notasi subdivisi standar 01 - 09 dari Tabel 3 ."},{"type":"example","text":"Contoh: koleksi sastra Ukraina 891.7908."}]'::jsonb,
            '[{"file":"Kelas 890-899.pdf","page":9,"raw_title":"891.7901 - 891.7909 Subdivisi Standar untuk Sastra Ukraina"},{"file":"Kelas 899.221.pdf","page":9,"raw_title":"891.7901 - 891.7909 Subdivisi Standar untuk Sastra Ukraina"}]'::jsonb,
            9,
            'Tambahkan pada nomor dasar 891.79 notasi subdivisi standar 01 - 09 dari Tabel 3 .
Contoh: koleksi sastra Ukraina 891.7908.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '892.1'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '892.1',
            'Sastra Semit Timur',
            NULL,
            '892.1 Sastra Semit Timur',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '892' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kesusastraan Indo-Eropa Timur dan Celtic"},{"type":"note","text":"Sastra Assyiria, sastra Babilonia, sastra Akkadia masuk ke kelas ini."},{"type":"note","text":"Tambahkan pada nomor dasar 892.1 notasi dari Tabel 3 ."},{"type":"example","text":"Contoh: puisi Semit Timur 892.11, drama Semit Timur 892.12, fiksi Semit Timur 892.13, esai Semit Timur 892.14, pidato Semit Timur"},{"type":"note","text":"892.15, surat-surat Semit Timur 892.16, humor dan satire Semit Timur 892.17, aneka ragam karya tulis Semit Timur 892.18."},{"type":"exclusion_note","text":"Jangan digunakan untuk karya komprehensif tentang bahasa dan sastra Semit Timur; kelaskan di nomor 492.1."}]'::jsonb,
            '[{"file":"Kelas 890-899.pdf","page":13,"raw_title":"892.1 Sastra Semit Timur"},{"file":"Kelas 899.221.pdf","page":13,"raw_title":"892.1 Sastra Semit Timur"}]'::jsonb,
            13,
            'Sastra Assyiria, sastra Babilonia, sastra Akkadia masuk ke kelas ini.
Tambahkan pada nomor dasar 892.1 notasi dari Tabel 3 .
Contoh: puisi Semit Timur 892.11, drama Semit Timur 892.12, fiksi Semit Timur 892.13, esai Semit Timur 892.14, pidato Semit Timur
892.15, surat-surat Semit Timur 892.16, humor dan satire Semit Timur 892.17, aneka ragam karya tulis Semit Timur 892.18.
Jangan digunakan untuk karya komprehensif tentang bahasa dan sastra Semit Timur; kelaskan di nomor 492.1.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '892.2'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '892.2',
            'Sastra Aramaik Barat',
            NULL,
            '892.2 Sastra Aramaik Barat',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '892' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kesusastraan Indo-Eropa Timur dan Celtic"},{"type":"note","text":"Sastra Samarita masuk ke kelas ini."},{"type":"note","text":"Tambahkan pada nomor dasar 892.2 notasi dari Tabel 3 ."},{"type":"example","text":"Contoh: puisi Aramaik Barat 892.21, drama Aramaik Barat 892.22, fiksi Aramaik Barat 892.23, esai Aramaik Barat 892.24, pidato"},{"type":"note","text":"Aramaik Barat 892.25, surat-surat Aramaik Barat 892.26, humor dan satire Aramaik Barat 892.27, aneka ragam karya tulis Aramaik"},{"type":"note","text":"Barat 892.28."},{"type":"exclusion_note","text":"Jangan digunakan untuk karya komprehensif tentang bahasa dan sastra Aramaik Barat; kelaskan di nomor 492.2."}]'::jsonb,
            '[{"file":"Kelas 890-899.pdf","page":13,"raw_title":"892.2 Sastra Aramaik Barat"},{"file":"Kelas 899.221.pdf","page":13,"raw_title":"892.2 Sastra Aramaik Barat"}]'::jsonb,
            13,
            'Sastra Samarita masuk ke kelas ini.
Tambahkan pada nomor dasar 892.2 notasi dari Tabel 3 .
Contoh: puisi Aramaik Barat 892.21, drama Aramaik Barat 892.22, fiksi Aramaik Barat 892.23, esai Aramaik Barat 892.24, pidato
Aramaik Barat 892.25, surat-surat Aramaik Barat 892.26, humor dan satire Aramaik Barat 892.27, aneka ragam karya tulis Aramaik
Barat 892.28.
Jangan digunakan untuk karya komprehensif tentang bahasa dan sastra Aramaik Barat; kelaskan di nomor 492.2.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '892.3'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '892.3',
            'Sastra Aramaik Timur',
            NULL,
            '892.3 Sastra Aramaik Timur',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '892' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kesusastraan Indo-Eropa Timur dan Celtic"},{"type":"note","text":"Sastra Syria masuk ke kelas ini."},{"type":"note","text":"Tambahkan pada nomor dasar 892.3 notasi dari Tabel 3 ."},{"type":"example","text":"Contoh: puisi Aramaik Timur 892.31, drama Aramaik Timur 892.32, fiksi Aramaik Timur 892.33, esai Aramaik Timur 892.34, pidato"},{"type":"note","text":"Aramaik Timur 892.35, surat-surat Aramaik Timur 892.36, humor dan satire Aramaik Timur 892.37, aneka ragam karya tulis Aramaik"},{"type":"note","text":"Timur 892.38."},{"type":"exclusion_note","text":"Jangan digunakan untuk karya komprehensif tentang bahasa dan sastra Aramaik Timur; kelaskan di nomor 492.3."}]'::jsonb,
            '[{"file":"Kelas 890-899.pdf","page":13,"raw_title":"892.3 Sastra Aramaik Timur"},{"file":"Kelas 899.221.pdf","page":13,"raw_title":"892.3 Sastra Aramaik Timur"}]'::jsonb,
            13,
            'Sastra Syria masuk ke kelas ini.
Tambahkan pada nomor dasar 892.3 notasi dari Tabel 3 .
Contoh: puisi Aramaik Timur 892.31, drama Aramaik Timur 892.32, fiksi Aramaik Timur 892.33, esai Aramaik Timur 892.34, pidato
Aramaik Timur 892.35, surat-surat Aramaik Timur 892.36, humor dan satire Aramaik Timur 892.37, aneka ragam karya tulis Aramaik
Timur 892.38.
Jangan digunakan untuk karya komprehensif tentang bahasa dan sastra Aramaik Timur; kelaskan di nomor 492.3.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '892.4'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '892.4',
            'Sastra Yahudi, Sastra Ibrani',
            NULL,
            '892.4 Sastra Yahudi, Sastra Ibrani',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '892' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kesusastraan Indo-Eropa Timur dan Celtic"},{"type":"note","text":"Tambahkan pada nomor dasar 892.4 notasi dari Tabel 3 ."},{"type":"example","text":"Contoh: puisi Ibrani 892.41, drama Ibrani 892.42, fiksi Ibrani 892.43, esai Ibrani 892.44, pidato Ibrani 892.45, surat-surat Ibrani 892.46,"},{"type":"note","text":"humor dan satire Ibrani 892.47, aneka ragam karya tulis Ibrani 892.48."},{"type":"exclusion_note","text":"Jangan digunakan untuk karya komprehensif tentang bahasa dan sastra Yahudi, karya komprehensif tentang bahasa dan sastra Ibrani;"},{"type":"scope_note","text":"kelaskan di nomor 492.4."}]'::jsonb,
            '[{"file":"Kelas 890-899.pdf","page":13,"raw_title":"892.4 Sastra Yahudi, Sastra Ibrani"},{"file":"Kelas 899.221.pdf","page":13,"raw_title":"892.4 Sastra Yahudi, Sastra Ibrani"}]'::jsonb,
            13,
            'Tambahkan pada nomor dasar 892.4 notasi dari Tabel 3 .
Contoh: puisi Ibrani 892.41, drama Ibrani 892.42, fiksi Ibrani 892.43, esai Ibrani 892.44, pidato Ibrani 892.45, surat-surat Ibrani 892.46,
humor dan satire Ibrani 892.47, aneka ragam karya tulis Ibrani 892.48.
Jangan digunakan untuk karya komprehensif tentang bahasa dan sastra Yahudi, karya komprehensif tentang bahasa dan sastra Ibrani;
kelaskan di nomor 492.4.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '892.6'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '892.6',
            'Sastra Kanaan',
            NULL,
            '892.6 Sastra Kanaan',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '892' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kesusastraan Indo-Eropa Timur dan Celtic"},{"type":"note","text":"Tambahkan pada nomor dasar 892.6 notasi dari Tabel 3 ."},{"type":"example","text":"Contoh: puisi Kanaan 892.61, drama Kanaan 892.62, fiksi Kanaan 892.63, esai Kanaan 892.64, pidato Kanaan 892.65, surat-surat"},{"type":"note","text":"Kanaan 892.66, humor dan satire Kanaan 892.67, aneka ragam karya tulis Kanaan 892.68."},{"type":"exclusion_note","text":"Jangan digunakan untuk karya komprehensif tentang bahasa dan sastra Kanaan; kelaskan di nomor 492.6."}]'::jsonb,
            '[{"file":"Kelas 890-899.pdf","page":14,"raw_title":"892.6 Sastra Kanaan"},{"file":"Kelas 899.221.pdf","page":14,"raw_title":"892.6 Sastra Kanaan"}]'::jsonb,
            14,
            'Tambahkan pada nomor dasar 892.6 notasi dari Tabel 3 .
Contoh: puisi Kanaan 892.61, drama Kanaan 892.62, fiksi Kanaan 892.63, esai Kanaan 892.64, pidato Kanaan 892.65, surat-surat
Kanaan 892.66, humor dan satire Kanaan 892.67, aneka ragam karya tulis Kanaan 892.68.
Jangan digunakan untuk karya komprehensif tentang bahasa dan sastra Kanaan; kelaskan di nomor 492.6.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '892.7'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '892.7',
            'Sastra Arab',
            NULL,
            '892.7 Sastra Arab',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '892' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kesusastraan Indo-Eropa Timur dan Celtic"},{"type":"note","text":"Sastra Arab Klasik, sastra Arab Modern, sastra Arab Baku masuk ke kelas ini."},{"type":"exclusion_note","text":"Jangan digunakan untuk karya komprehensif tentang bahasa dan sastra Arab; kelaskan di nomor 492.7."}]'::jsonb,
            '[{"file":"Kelas 890-899.pdf","page":14,"raw_title":"892.7 Sastra Arab"},{"file":"Kelas 899.221.pdf","page":14,"raw_title":"892.7 Sastra Arab"}]'::jsonb,
            14,
            'Sastra Arab Klasik, sastra Arab Modern, sastra Arab Baku masuk ke kelas ini.
Jangan digunakan untuk karya komprehensif tentang bahasa dan sastra Arab; kelaskan di nomor 492.7.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '892.8'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '892.8',
            'Sastra Ethiopia',
            NULL,
            '892.8 Sastra Ethiopia',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '892' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kesusastraan Indo-Eropa Timur dan Celtic"},{"type":"note","text":"Sastra Gurage, sastra Harari, karya komprehensif tentang sastra Semit Selatan masuk ke kelas ini."},{"type":"note","text":"Tambahkan pada nomor dasar 892.8 notasi 1 - 8 dari Tabel 3 ."},{"type":"example","text":"Contoh: puisi Ethiopia 892.81, drama Ethiopia 892.82, fiksi Ethiopia 892.83, esai Ethiopia 892.84, pidato Ethiopia 892.85, surat-surat"},{"type":"note","text":"Ethiopia 892.86, humor dan satire Ethiopia 892.87, aneka ragam karya tulis Ethiopia 892.88."},{"type":"exclusion_note","text":"Jangan digunakan untuk karya komprehensif tentang bahasa dan sastra Ethiopia; kelaskan di nomor 492.8."}]'::jsonb,
            '[{"file":"Kelas 890-899.pdf","page":15,"raw_title":"892.8 Sastra Ethiopia"},{"file":"Kelas 899.221.pdf","page":15,"raw_title":"892.8 Sastra Ethiopia"}]'::jsonb,
            15,
            'Sastra Gurage, sastra Harari, karya komprehensif tentang sastra Semit Selatan masuk ke kelas ini.
Tambahkan pada nomor dasar 892.8 notasi 1 - 8 dari Tabel 3 .
Contoh: puisi Ethiopia 892.81, drama Ethiopia 892.82, fiksi Ethiopia 892.83, esai Ethiopia 892.84, pidato Ethiopia 892.85, surat-surat
Ethiopia 892.86, humor dan satire Ethiopia 892.87, aneka ragam karya tulis Ethiopia 892.88.
Jangan digunakan untuk karya komprehensif tentang bahasa dan sastra Ethiopia; kelaskan di nomor 492.8.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '892.9'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '892.9',
            'Sastra Arab Selatan',
            NULL,
            '892.9 Sastra Arab Selatan',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '892' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kesusastraan Indo-Eropa Timur dan Celtic"},{"type":"note","text":"Sastra Mahri, sastra Sokotri masuk ke kelas ini."},{"type":"note","text":"Tambahkan pada nomor dasar 892.9 notasi 1 - 8 dari Tabel 3 ."},{"type":"example","text":"Contoh: puisi Arab Selatan 892.91, drama Arab Selatan 892.92, fiksi Arab Selatan 892.93, esai Arab Selatan 892.94, pidato Arab"},{"type":"note","text":"Selatan 892.95, surat-surat Arab Selatan 892.96, humor dan satire Arab Selatan 892.97, aneka ragam karya tulis Arab Selatan 892.98."},{"type":"exclusion_note","text":"Jangan digunakan untuk karya komprehensif tentang bahasa dan sastra Arab Selatan; kelaskan di nomor 492.9."},{"type":"note","text":"Kesusastraan Afro-Asia Non-Semit"}]'::jsonb,
            '[{"file":"Kelas 890-899.pdf","page":15,"raw_title":"892.9 Sastra Arab Selatan"},{"file":"Kelas 899.221.pdf","page":15,"raw_title":"892.9 Sastra Arab Selatan"}]'::jsonb,
            15,
            'Sastra Mahri, sastra Sokotri masuk ke kelas ini.
Tambahkan pada nomor dasar 892.9 notasi 1 - 8 dari Tabel 3 .
Contoh: puisi Arab Selatan 892.91, drama Arab Selatan 892.92, fiksi Arab Selatan 892.93, esai Arab Selatan 892.94, pidato Arab
Selatan 892.95, surat-surat Arab Selatan 892.96, humor dan satire Arab Selatan 892.97, aneka ragam karya tulis Arab Selatan 892.98.
Jangan digunakan untuk karya komprehensif tentang bahasa dan sastra Arab Selatan; kelaskan di nomor 492.9.
Kesusastraan Afro-Asia Non-Semit'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '892.71 - 892.78'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '892.71 - 892.78',
            'Subdivisi Sastra Arab',
            NULL,
            '892.71 - 892.78 Subdivisi Sastra Arab',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '892' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'number_range',
            'verified',
            'pending',
            TRUE,
            FALSE,
            '[{"type":"group_header","text":"Kesusastraan Indo-Eropa Timur dan Celtic"},{"type":"note","text":"Tambahkan pada nomor dasar 892.7 notasi 1 - 8 dari Tabel 3 ."},{"type":"example","text":"Contoh: puisi Arab 892.71, drama Arab 892.72, fiksi Arab 892.73, esai Arab 892.74, pidato Arab 892.75, surat-surat Arab 892.76, humor"},{"type":"note","text":"dan satire Arab 892.77, aneka ragam karya tulis Arab 892.78."}]'::jsonb,
            '[{"file":"Kelas 890-899.pdf","page":14,"raw_title":"892.71 - 892.78 Subdivisi Sastra Arab"},{"file":"Kelas 899.221.pdf","page":14,"raw_title":"892.71 - 892.78 Subdivisi Sastra Arab"}]'::jsonb,
            14,
            'Tambahkan pada nomor dasar 892.7 notasi 1 - 8 dari Tabel 3 .
Contoh: puisi Arab 892.71, drama Arab 892.72, fiksi Arab 892.73, esai Arab 892.74, pidato Arab 892.75, surat-surat Arab 892.76, humor
dan satire Arab 892.77, aneka ragam karya tulis Arab 892.78.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '892.701 - 892.709'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '892.701 - 892.709',
            'Subdivisi Standar untuk Sastra Arab',
            NULL,
            '892.701 - 892.709 Subdivisi Standar untuk Sastra Arab',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '892' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'number_range',
            'verified',
            'pending',
            TRUE,
            FALSE,
            '[{"type":"group_header","text":"Kesusastraan Indo-Eropa Timur dan Celtic"},{"type":"note","text":"Tambahkan pada nomor dasar 892.7 notasi subdivisi standar 01 - 09 dari Tabel 3 ."},{"type":"example","text":"Contoh: koleksi sastra Arab 892.708."}]'::jsonb,
            '[{"file":"Kelas 890-899.pdf","page":14,"raw_title":"892.701 - 892.709 Subdivisi Standar untuk Sastra Arab"},{"file":"Kelas 899.221.pdf","page":14,"raw_title":"892.701 - 892.709 Subdivisi Standar untuk Sastra Arab"}]'::jsonb,
            14,
            'Tambahkan pada nomor dasar 892.7 notasi subdivisi standar 01 - 09 dari Tabel 3 .
Contoh: koleksi sastra Arab 892.708.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '893.1'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '893.1',
            'Sastra Mesir',
            NULL,
            '893.1 Sastra Mesir',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '893' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kesusastraan Indo-Eropa Timur dan Celtic"},{"type":"note","text":"Tambahkan pada nomor dasar 893.1 notasi dari Tabel 3 ."},{"type":"example","text":"Contoh: puisi Mesir 893.11, drama Mesir 893.12, fiksi Mesir 893.13, esai Mesir 893.14, pidato Mesir 893.15, surat-surat Mesir 893.16,"},{"type":"note","text":"humor dan satire Mesir 893.17, aneka ragam karya tulis Mesir 893.18."},{"type":"exclusion_note","text":"Jangan digunakan untuk karya komprehensif tentang bahasa dan sastra Mesir; kelaskan di nomor 493.1."}]'::jsonb,
            '[{"file":"Kelas 890-899.pdf","page":15,"raw_title":"893.1 Sastra Mesir"},{"file":"Kelas 899.221.pdf","page":15,"raw_title":"893.1 Sastra Mesir"}]'::jsonb,
            15,
            'Tambahkan pada nomor dasar 893.1 notasi dari Tabel 3 .
Contoh: puisi Mesir 893.11, drama Mesir 893.12, fiksi Mesir 893.13, esai Mesir 893.14, pidato Mesir 893.15, surat-surat Mesir 893.16,
humor dan satire Mesir 893.17, aneka ragam karya tulis Mesir 893.18.
Jangan digunakan untuk karya komprehensif tentang bahasa dan sastra Mesir; kelaskan di nomor 493.1.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '893.2'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '893.2',
            'Sastra Koptik',
            NULL,
            '893.2 Sastra Koptik',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '893' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kesusastraan Indo-Eropa Timur dan Celtic"},{"type":"note","text":"Tambahkan pada nomor dasar 893.2 notasi dari Tabel 3 ."},{"type":"example","text":"Contoh: puisi Koptik 893.21, drama Koptik 893.22, fiksi Koptik 893.23, esai Koptik 893.24, pidato Koptik 893.25, surat-surat Koptik"},{"type":"note","text":"893.26, humor dan satire Koptik 893.27, aneka ragam karya tulis Koptik 893.28."},{"type":"exclusion_note","text":"Jangan digunakan untuk karya komprehensif tentang bahasa dan sastra Koptik; kelaskan di nomor 493.2."}]'::jsonb,
            '[{"file":"Kelas 890-899.pdf","page":15,"raw_title":"893.2 Sastra Koptik"},{"file":"Kelas 899.221.pdf","page":15,"raw_title":"893.2 Sastra Koptik"}]'::jsonb,
            15,
            'Tambahkan pada nomor dasar 893.2 notasi dari Tabel 3 .
Contoh: puisi Koptik 893.21, drama Koptik 893.22, fiksi Koptik 893.23, esai Koptik 893.24, pidato Koptik 893.25, surat-surat Koptik
893.26, humor dan satire Koptik 893.27, aneka ragam karya tulis Koptik 893.28.
Jangan digunakan untuk karya komprehensif tentang bahasa dan sastra Koptik; kelaskan di nomor 493.2.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '893.33'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '893.33',
            'Sastra Tamazight',
            NULL,
            '893.33 Sastra Tamazight',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '893' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kesusastraan Indo-Eropa Timur dan Celtic"},{"type":"note","text":"Tambahkan pada nomor dasar 893.33 notasi dari Tabel 3 ."},{"type":"example","text":"Contoh: puisi Tamazight 893.331, drama Tamazight 893.332, fiksi Tamazight 893.333, esai Tamazight 893.334, pidato Tamazight"},{"type":"note","text":"893.335, surat-surat Tamazight 893.336, humor dan satire Tamazight 893.337, aneka ragam karya tulis Tamazight 893.338."},{"type":"exclusion_note","text":"Jangan digunakan untuk karya komprehensif tentang bahasa dan sastra Tamazight; kelaskan di nomor 493.33."}]'::jsonb,
            '[{"file":"Kelas 890-899.pdf","page":16,"raw_title":"893.33 Sastra Tamazight"},{"file":"Kelas 899.221.pdf","page":16,"raw_title":"893.33 Sastra Tamazight"}]'::jsonb,
            16,
            'Tambahkan pada nomor dasar 893.33 notasi dari Tabel 3 .
Contoh: puisi Tamazight 893.331, drama Tamazight 893.332, fiksi Tamazight 893.333, esai Tamazight 893.334, pidato Tamazight
893.335, surat-surat Tamazight 893.336, humor dan satire Tamazight 893.337, aneka ragam karya tulis Tamazight 893.338.
Jangan digunakan untuk karya komprehensif tentang bahasa dan sastra Tamazight; kelaskan di nomor 493.33.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '893.34'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '893.34',
            'Sastra Kabile',
            NULL,
            '893.34 Sastra Kabile',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '893' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kesusastraan Indo-Eropa Timur dan Celtic"},{"type":"note","text":"Tambahkan pada nomor dasar 893.34 notasi dari Tabel 3 ."},{"type":"example","text":"Contoh: puisi Kabile 893.341, drama Kabile 893.342, fiksi Kabile 893.343, esai Kabile 893.344, pidato Kabile 893.345, surat-surat"},{"type":"note","text":"Kabile 893.346, humor dan satire Kabile 893.347, aneka ragam karya tulis Kabile 893.348."},{"type":"exclusion_note","text":"Jangan digunakan untuk karya komprehensif tentang bahasa dan sastra Kabile; kelaskan di nomor 493.34."}]'::jsonb,
            '[{"file":"Kelas 890-899.pdf","page":16,"raw_title":"893.34 Sastra Kabile"},{"file":"Kelas 899.221.pdf","page":16,"raw_title":"893.34 Sastra Kabile"}]'::jsonb,
            16,
            'Tambahkan pada nomor dasar 893.34 notasi dari Tabel 3 .
Contoh: puisi Kabile 893.341, drama Kabile 893.342, fiksi Kabile 893.343, esai Kabile 893.344, pidato Kabile 893.345, surat-surat
Kabile 893.346, humor dan satire Kabile 893.347, aneka ragam karya tulis Kabile 893.348.
Jangan digunakan untuk karya komprehensif tentang bahasa dan sastra Kabile; kelaskan di nomor 493.34.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '893.38'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '893.38',
            'Sastra Tamasek',
            NULL,
            '893.38 Sastra Tamasek',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '893' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kesusastraan Indo-Eropa Timur dan Celtic"},{"type":"note","text":"Tambahkan pada nomor dasar 893.38 notasi dari Tabel 3 ."},{"type":"example","text":"Contoh: puisi Tamasek 893.381, drama Tamasek 893.382, fiksi Tamasek 893.383, esai Tamasek 893.384, pidato Tamasek 893.385,"},{"type":"note","text":"surat-surat Tamasek 893.386, humor dan satire Tamasek 893.387, aneka ragam karya tulis Tamasek 893.388."},{"type":"exclusion_note","text":"Jangan digunakan untuk karya komprehensif tentang bahasa dan sastra Tamasek; kelaskan di nomor 493.38."}]'::jsonb,
            '[{"file":"Kelas 890-899.pdf","page":16,"raw_title":"893.38 Sastra Tamasek"},{"file":"Kelas 899.221.pdf","page":16,"raw_title":"893.38 Sastra Tamasek"}]'::jsonb,
            16,
            'Tambahkan pada nomor dasar 893.38 notasi dari Tabel 3 .
Contoh: puisi Tamasek 893.381, drama Tamasek 893.382, fiksi Tamasek 893.383, esai Tamasek 893.384, pidato Tamasek 893.385,
surat-surat Tamasek 893.386, humor dan satire Tamasek 893.387, aneka ragam karya tulis Tamasek 893.388.
Jangan digunakan untuk karya komprehensif tentang bahasa dan sastra Tamasek; kelaskan di nomor 493.38.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '893.54'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '893.54',
            'Sastra Somali',
            NULL,
            '893.54 Sastra Somali',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '893' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kesusastraan Indo-Eropa Timur dan Celtic"},{"type":"note","text":"Tambahkan pada nomor dasar 893.54 notasi dari Tabel 3 ."},{"type":"example","text":"Contoh: puisi Somali 893.541, drama Somali 893.542, fiksi Somali 893.543, esai Somali 893.544, pidato Somali 893.545, surat-surat"},{"type":"note","text":"Somali 893.546, humor dan satire Somali 893.547, aneka ragam karya tulis Somali 893.548."},{"type":"exclusion_note","text":"Jangan digunakan untuk karya komprehensif tentang bahasa dan sastra Somali; kelaskan di nomor 493.54."}]'::jsonb,
            '[{"file":"Kelas 890-899.pdf","page":16,"raw_title":"893.54 Sastra Somali"},{"file":"Kelas 899.221.pdf","page":16,"raw_title":"893.54 Sastra Somali"}]'::jsonb,
            16,
            'Tambahkan pada nomor dasar 893.54 notasi dari Tabel 3 .
Contoh: puisi Somali 893.541, drama Somali 893.542, fiksi Somali 893.543, esai Somali 893.544, pidato Somali 893.545, surat-surat
Somali 893.546, humor dan satire Somali 893.547, aneka ragam karya tulis Somali 893.548.
Jangan digunakan untuk karya komprehensif tentang bahasa dan sastra Somali; kelaskan di nomor 493.54.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '893.55'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '893.55',
            'Sastra Oromo',
            NULL,
            '893.55 Sastra Oromo',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '893' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kesusastraan Indo-Eropa Timur dan Celtic"},{"type":"note","text":"Tambahkan pada nomor dasar 893.55 notasi dari Tabel 3 ."},{"type":"example","text":"Contoh: puisi Oromo 893.551, drama Oromo 893.552, fiksi Oromo 893.553, esai Oromo 893.554, pidato Oromo 893.555, surat-surat"},{"type":"note","text":"Oromo 893.556, humor dan satire Oromo 893.557, aneka ragam karya tulis Oromo 893.558."},{"type":"exclusion_note","text":"Jangan digunakan untuk karya komprehensif tentang bahasa dan sastra Oromo; kelaskan di nomor 493.55."}]'::jsonb,
            '[{"file":"Kelas 890-899.pdf","page":17,"raw_title":"893.55 Sastra Oromo"},{"file":"Kelas 899.221.pdf","page":17,"raw_title":"893.55 Sastra Oromo"}]'::jsonb,
            17,
            'Tambahkan pada nomor dasar 893.55 notasi dari Tabel 3 .
Contoh: puisi Oromo 893.551, drama Oromo 893.552, fiksi Oromo 893.553, esai Oromo 893.554, pidato Oromo 893.555, surat-surat
Oromo 893.556, humor dan satire Oromo 893.557, aneka ragam karya tulis Oromo 893.558.
Jangan digunakan untuk karya komprehensif tentang bahasa dan sastra Oromo; kelaskan di nomor 493.55.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '893.77'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '893.77',
            'Sastra Hausa',
            NULL,
            '893.77 Sastra Hausa',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '893' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kesusastraan Indo-Eropa Timur dan Celtic"},{"type":"note","text":"Tambahkan pada nomor dasar 893.77 notasi dari Tabel 3 ."},{"type":"example","text":"Contoh: puisi Hausa 893.771, drama Hausa 893.772, fiksi Hausa 893.773, esai Hausa 893.774, pidato Hausa 893.775, surat-surat"},{"type":"note","text":"Hausa 893.776, humor dan satire Hausa 893.777, aneka ragam karya tulis Hausa 893.778."},{"type":"exclusion_note","text":"Jangan digunakan untuk karya komprehensif tentang bahasa dan sastra Hausa; kelaskan di nomor 493.77."},{"type":"note","text":"Kesusastraan Altaik, Ural, Kesusastraan Asia Selatan Lainnya"}]'::jsonb,
            '[{"file":"Kelas 890-899.pdf","page":17,"raw_title":"893.77 Sastra Hausa"},{"file":"Kelas 899.221.pdf","page":17,"raw_title":"893.77 Sastra Hausa"}]'::jsonb,
            17,
            'Tambahkan pada nomor dasar 893.77 notasi dari Tabel 3 .
Contoh: puisi Hausa 893.771, drama Hausa 893.772, fiksi Hausa 893.773, esai Hausa 893.774, pidato Hausa 893.775, surat-surat
Hausa 893.776, humor dan satire Hausa 893.777, aneka ragam karya tulis Hausa 893.778.
Jangan digunakan untuk karya komprehensif tentang bahasa dan sastra Hausa; kelaskan di nomor 493.77.
Kesusastraan Altaik, Ural, Kesusastraan Asia Selatan Lainnya'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '894.811'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '894.811',
            'Sastra Tamil',
            NULL,
            '894.811 Sastra Tamil',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '894.8' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kesusastraan Indo-Eropa Timur dan Celtic"},{"type":"note","text":"Tambahkan pada nomor dasar 894.811 notasi dari Tabel 3 ."},{"type":"example","text":"Contoh: puisi Tamil 894.8111, drama Tamil 894.8112, fiksi Tamil 894.8113, esai Tamil 894.8114, pidato Tamil 894.8115, surat-surat Tamil"},{"type":"note","text":"894.8116, humor dan satire Tamil 894.8117, aneka ragam karya tulis Tamil 894.8118."},{"type":"exclusion_note","text":"Jangan digunakan untuk karya komprehensif tentang bahasa dan sastra Tamil; kelaskan di nomor 494.811."},{"type":"note","text":"Kesusastraan Asia Timur dan Asia Tenggara"}]'::jsonb,
            '[{"file":"Kelas 890-899.pdf","page":20,"raw_title":"894.811 Sastra Tamil"},{"file":"Kelas 899.221.pdf","page":20,"raw_title":"894.811 Sastra Tamil"}]'::jsonb,
            20,
            'Tambahkan pada nomor dasar 894.811 notasi dari Tabel 3 .
Contoh: puisi Tamil 894.8111, drama Tamil 894.8112, fiksi Tamil 894.8113, esai Tamil 894.8114, pidato Tamil 894.8115, surat-surat Tamil
894.8116, humor dan satire Tamil 894.8117, aneka ragam karya tulis Tamil 894.8118.
Jangan digunakan untuk karya komprehensif tentang bahasa dan sastra Tamil; kelaskan di nomor 494.811.
Kesusastraan Asia Timur dan Asia Tenggara'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '891.29'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '891.29',
            'Sastra Vedic, Sastra Indo-Arya Kuno',
            NULL,
            '891.29 Sastra Vedic, Sastra Indo-Arya Kuno',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '891.2' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kesusastraan Indo-Eropa Timur dan Celtic"},{"type":"note","text":"Sastra India Kuno masuk ke kelas ini."},{"type":"note","text":"Tambahkan pada nomor dasar 891.29 notasi dari Tabel 3 ."},{"type":"example","text":"Contoh: puisi India Kuno 891.291, drama India Kuno 891.292, fiksi India Kuno 891.293, esai India Kuno 891.294, pidato India Kuno"},{"type":"note","text":"891.295, surat-surat India Kuno 891.296, humor dan satire India Kuno 891.297, aneka ragam karya tulis India Kuno 891.298."},{"type":"exclusion_note","text":"Jangan digunakan untuk sastra India berbahasa Inggris; kelaskan di nomor 828.9935 atau nomor opsional In820."},{"type":"exclusion_note","text":"Jangan digunakan untuk karya komprehensif tentang bahasa dan sastra Vedic, karya komprehensif tentang bahasa dan sastra Indo-"},{"type":"note","text":"Arya Kuno; kelaskan di nomor 491.29."}]'::jsonb,
            '[{"file":"Kelas 890-899.pdf","page":1,"raw_title":"891.29 Sastra Vedic, Sastra Indo-Arya Kuno"},{"file":"Kelas 899.221.pdf","page":1,"raw_title":"891.29 Sastra Vedic, Sastra Indo-Arya Kuno"}]'::jsonb,
            1,
            'Sastra India Kuno masuk ke kelas ini.
Tambahkan pada nomor dasar 891.29 notasi dari Tabel 3 .
Contoh: puisi India Kuno 891.291, drama India Kuno 891.292, fiksi India Kuno 891.293, esai India Kuno 891.294, pidato India Kuno
891.295, surat-surat India Kuno 891.296, humor dan satire India Kuno 891.297, aneka ragam karya tulis India Kuno 891.298.
Jangan digunakan untuk sastra India berbahasa Inggris; kelaskan di nomor 828.9935 atau nomor opsional In820.
Jangan digunakan untuk karya komprehensif tentang bahasa dan sastra Vedic, karya komprehensif tentang bahasa dan sastra Indo-
Arya Kuno; kelaskan di nomor 491.29.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '891.42'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '891.42',
            'Sastra Panjabi, Sastra Punjab',
            NULL,
            '891.42 Sastra Panjabi, Sastra Punjab',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '891.4' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kesusastraan Indo-Eropa Timur dan Celtic"},{"type":"note","text":"Tambahkan pada nomor dasar 891.2 notasi dari Tabel 3 ."},{"type":"example","text":"Contoh: puisi Punjab 891.421, drama Punjab 891.422, fiksi Punjab 891.423, esai Punjab 891.424, pidato Punjab 891.425, surat-surat"},{"type":"note","text":"Punjab 891.426, humor dan satire Punjab 891.427, aneka ragam karya tulis Punjab 891.428."},{"type":"exclusion_note","text":"Jangan digunakan untuk karya komprehensif tentang bahasa dan sastra Punjabi; kelaskan di nomor 491.42."}]'::jsonb,
            '[{"file":"Kelas 890-899.pdf","page":3,"raw_title":"891.42 Sastra Panjabi, Sastra Punjab"},{"file":"Kelas 899.221.pdf","page":3,"raw_title":"891.42 Sastra Panjabi, Sastra Punjab"}]'::jsonb,
            3,
            'Tambahkan pada nomor dasar 891.2 notasi dari Tabel 3 .
Contoh: puisi Punjab 891.421, drama Punjab 891.422, fiksi Punjab 891.423, esai Punjab 891.424, pidato Punjab 891.425, surat-surat
Punjab 891.426, humor dan satire Punjab 891.427, aneka ragam karya tulis Punjab 891.428.
Jangan digunakan untuk karya komprehensif tentang bahasa dan sastra Punjabi; kelaskan di nomor 491.42.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '891.43'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '891.43',
            'Sastra Hindi Barat',
            NULL,
            '891.43 Sastra Hindi Barat',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '891.4' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kesusastraan Indo-Eropa Timur dan Celtic"},{"type":"note","text":"Karya komprehensif tentang sastra Hindi masuk ke kelas ini."},{"type":"exclusion_note","text":"Jangan digunakan untuk karya komprehensif tentang bahasa dan sastra Hindi Barat; kelaskan di nomor 491.43."}]'::jsonb,
            '[{"file":"Kelas 890-899.pdf","page":3,"raw_title":"891.43 Sastra Hindi Barat"},{"file":"Kelas 899.221.pdf","page":3,"raw_title":"891.43 Sastra Hindi Barat"}]'::jsonb,
            3,
            'Karya komprehensif tentang sastra Hindi masuk ke kelas ini.
Jangan digunakan untuk karya komprehensif tentang bahasa dan sastra Hindi Barat; kelaskan di nomor 491.43.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '891.44'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '891.44',
            'Sastra Bengali',
            NULL,
            '891.44 Sastra Bengali',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '891.4' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kesusastraan Indo-Eropa Timur dan Celtic"},{"type":"note","text":"Tambahkan pada nomor dasar 891.44 notasi dari Tabel 3 ."},{"type":"example","text":"Contoh: puisi Bengali 891.441, drama Bengali 891.442, fiksi Bengali 891.443, esai Bengali 891.444, pidato Bengali 891.445, surat-surat"},{"type":"note","text":"Bengali 891.446, humor dan satire Bengali 891.447, aneka ragam karya tulis Bengali 891.448."},{"type":"exclusion_note","text":"Jangan digunakan untuk karya komprehensif tentang bahasa dan sastra Bangali; kelaskan di nomor 491.44."}]'::jsonb,
            '[{"file":"Kelas 890-899.pdf","page":3,"raw_title":"891.44 Sastra Bengali"},{"file":"Kelas 899.221.pdf","page":3,"raw_title":"891.44 Sastra Bengali"}]'::jsonb,
            3,
            'Tambahkan pada nomor dasar 891.44 notasi dari Tabel 3 .
Contoh: puisi Bengali 891.441, drama Bengali 891.442, fiksi Bengali 891.443, esai Bengali 891.444, pidato Bengali 891.445, surat-surat
Bengali 891.446, humor dan satire Bengali 891.447, aneka ragam karya tulis Bengali 891.448.
Jangan digunakan untuk karya komprehensif tentang bahasa dan sastra Bangali; kelaskan di nomor 491.44.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '891.45'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '891.45',
            'Sastra Assam, Sastra Bihari, Sastra Oriya',
            NULL,
            '891.45 Sastra Assam, Sastra Bihari, Sastra Oriya',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '891.4' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kesusastraan Indo-Eropa Timur dan Celtic"},{"type":"note","text":"Tambahkan pada nomor dasar 891.45 notasi dari Tabel 3 ."},{"type":"example","text":"Contoh: puisi Assam, Bihari, Oriya 891.451; drama Assam, Bihari, Oriya 891.452; fiksi Assam, Bihari, Oriya 891.453; esai Assam, Bihari,"},{"type":"note","text":"Oriya 891.454; pidato Assam, Bihari, Oriya 891.455; surat-surat Assam, Bihari, Oriya 891.456; humor dan satire Assam, Bihari, Oriya"},{"type":"note","text":"891.457; aneka ragam karya tulis Assam, Bihari, Oriya 891.458."},{"type":"exclusion_note","text":"Jangan digunakan untuk karya komprehensif tentang bahasa dan sastra Assam, Bihari, Oriya; kelaskan di nomor 491.45."}]'::jsonb,
            '[{"file":"Kelas 890-899.pdf","page":4,"raw_title":"891.45 Sastra Assam, Sastra Bihari, Sastra Oriya"},{"file":"Kelas 899.221.pdf","page":4,"raw_title":"891.45 Sastra Assam, Sastra Bihari, Sastra Oriya"}]'::jsonb,
            4,
            'Tambahkan pada nomor dasar 891.45 notasi dari Tabel 3 .
Contoh: puisi Assam, Bihari, Oriya 891.451; drama Assam, Bihari, Oriya 891.452; fiksi Assam, Bihari, Oriya 891.453; esai Assam, Bihari,
Oriya 891.454; pidato Assam, Bihari, Oriya 891.455; surat-surat Assam, Bihari, Oriya 891.456; humor dan satire Assam, Bihari, Oriya
891.457; aneka ragam karya tulis Assam, Bihari, Oriya 891.458.
Jangan digunakan untuk karya komprehensif tentang bahasa dan sastra Assam, Bihari, Oriya; kelaskan di nomor 491.45.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '891.46'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '891.46',
            'Sastra Marathi dan Sastra Konkani',
            NULL,
            '891.46 Sastra Marathi dan Sastra Konkani',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '891.4' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kesusastraan Indo-Eropa Timur dan Celtic"},{"type":"note","text":"Tambahkan pada nomor dasar 891.46 notasi dari Tabel 3 ."},{"type":"example","text":"Contoh: puisi Marathi dan Konkani 891.461, drama Marathi dan Konkani 891.462, fiksi Marathi dan Konkani 891.463, esai Marathi dan"},{"type":"note","text":"Konkani 891.464, pidato Marathi dan Konkani 891.465, surat-surat Marathi dan Konkani 891.466, humor dan satire Marathi dan"},{"type":"note","text":"Konkani 891.467, aneka ragam karya tulis Marathi dan Konkani 891.468."},{"type":"exclusion_note","text":"Jangan digunakan untuk karya komprehensif tentang bahasa dan sastra Marathi, karya komprehensif tentang bahasa dan sastra"},{"type":"note","text":"Konkani; kelaskan di nomor 491.46."}]'::jsonb,
            '[{"file":"Kelas 890-899.pdf","page":4,"raw_title":"891.46 Sastra Marathi dan Sastra Konkani"},{"file":"Kelas 899.221.pdf","page":4,"raw_title":"891.46 Sastra Marathi dan Sastra Konkani"}]'::jsonb,
            4,
            'Tambahkan pada nomor dasar 891.46 notasi dari Tabel 3 .
Contoh: puisi Marathi dan Konkani 891.461, drama Marathi dan Konkani 891.462, fiksi Marathi dan Konkani 891.463, esai Marathi dan
Konkani 891.464, pidato Marathi dan Konkani 891.465, surat-surat Marathi dan Konkani 891.466, humor dan satire Marathi dan
Konkani 891.467, aneka ragam karya tulis Marathi dan Konkani 891.468.
Jangan digunakan untuk karya komprehensif tentang bahasa dan sastra Marathi, karya komprehensif tentang bahasa dan sastra
Konkani; kelaskan di nomor 491.46.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '891.47'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '891.47',
            'Sastra Gujarati, Sastra Bhili, Sastra Rajasthani',
            NULL,
            '891.47 Sastra Gujarati, Sastra Bhili, Sastra Rajasthani',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '891.4' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kesusastraan Indo-Eropa Timur dan Celtic"},{"type":"note","text":"Tambahkan pada nomor dasar 891.47 notasi dari Tabel 3 ."},{"type":"example","text":"Contoh: puisi Gujarati, Bhili, Rajasthani 891.471; drama Gujarati, Bhili, Rajasthani 891.472; fiksi Gujarati, Bhili, Rajasthani 891.473; esai"},{"type":"note","text":"Gujarati, Bhili, Rajasthani 891.474; pidato Gujarati, Bhili, Rajasthani 891.475; surat-surat Gujarati, Bhili, Rajasthani 891.476; humor dan"},{"type":"note","text":"satire Gujarati, Bhili, Rajasthani 891.477; aneka ragam karya tulis Gujarati, Bhili, Rajasthani 891.478."},{"type":"exclusion_note","text":"Jangan digunakan untuk karya komprehensif tentang bahasa dan sastra Gujarati, Bhili, Rajasthani; kelaskan di nomor 491.47."}]'::jsonb,
            '[{"file":"Kelas 890-899.pdf","page":4,"raw_title":"891.47 Sastra Gujarati, Sastra Bhili, Sastra Rajasthani"},{"file":"Kelas 899.221.pdf","page":4,"raw_title":"891.47 Sastra Gujarati, Sastra Bhili, Sastra Rajasthani"}]'::jsonb,
            4,
            'Tambahkan pada nomor dasar 891.47 notasi dari Tabel 3 .
Contoh: puisi Gujarati, Bhili, Rajasthani 891.471; drama Gujarati, Bhili, Rajasthani 891.472; fiksi Gujarati, Bhili, Rajasthani 891.473; esai
Gujarati, Bhili, Rajasthani 891.474; pidato Gujarati, Bhili, Rajasthani 891.475; surat-surat Gujarati, Bhili, Rajasthani 891.476; humor dan
satire Gujarati, Bhili, Rajasthani 891.477; aneka ragam karya tulis Gujarati, Bhili, Rajasthani 891.478.
Jangan digunakan untuk karya komprehensif tentang bahasa dan sastra Gujarati, Bhili, Rajasthani; kelaskan di nomor 491.47.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '891.48'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '891.48',
            'Sastra Sinhalese, Sastra Sinhala, Sastra Maldiva',
            NULL,
            '891.48 Sastra Sinhalese, Sastra Sinhala, Sastra Maldiva',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '891.4' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kesusastraan Indo-Eropa Timur dan Celtic"},{"type":"note","text":"Tambahkan pada nomor dasar 891.48 notasi dari Tabel 3 ."},{"type":"example","text":"Contoh: puisi Sinhalese, Sinhala, Maldiva 891.481; drama Sinhalese, Sinhala, Maldiva 891.482; fiksi Sinhalese, Sinhala, Maldiva"},{"type":"note","text":"891.483; esai Sinhalese, Sinhala, Maldiva 891.484; pidato Sinhalese, Sinhala, Maldiva 891.485; surat-surat Sinhalese, Sinhala, Maldiva"},{"type":"note","text":"891.486; humor dan satire Sinhalese, Sinhala, Maldiva 891.487; aneka ragam karya tulis Sinhalese, Sinhala, Maldiva 891.488."},{"type":"exclusion_note","text":"Jangan digunakan untuk karya komprehensif tentang bahasa dan sastra Sinhalese, Sinhala, Maldiva; kelaskan di nomor 491.48."}]'::jsonb,
            '[{"file":"Kelas 890-899.pdf","page":4,"raw_title":"891.48 Sastra Sinhalese, Sastra Sinhala, Sastra Maldiva"},{"file":"Kelas 899.221.pdf","page":4,"raw_title":"891.48 Sastra Sinhalese, Sastra Sinhala, Sastra Maldiva"}]'::jsonb,
            4,
            'Tambahkan pada nomor dasar 891.48 notasi dari Tabel 3 .
Contoh: puisi Sinhalese, Sinhala, Maldiva 891.481; drama Sinhalese, Sinhala, Maldiva 891.482; fiksi Sinhalese, Sinhala, Maldiva
891.483; esai Sinhalese, Sinhala, Maldiva 891.484; pidato Sinhalese, Sinhala, Maldiva 891.485; surat-surat Sinhalese, Sinhala, Maldiva
891.486; humor dan satire Sinhalese, Sinhala, Maldiva 891.487; aneka ragam karya tulis Sinhalese, Sinhala, Maldiva 891.488.
Jangan digunakan untuk karya komprehensif tentang bahasa dan sastra Sinhalese, Sinhala, Maldiva; kelaskan di nomor 491.48.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '891.49'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '891.49',
            'Sastra Indo-Arya Lainnya',
            NULL,
            '891.49 Sastra Indo-Arya Lainnya',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '891.4' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kesusastraan Indo-Eropa Timur dan Celtic"},{"type":"note","text":"Nuristani, Kafiri, Awadhi, Bagheli, Chattisgarhi, Fiji Hindi, Nepali, Pahari, Garhwali, Romani, Dardic, Pisacha, Kashmiri, Khowar,"},{"type":"note","text":"Kohistani, Shina masuk ke kelas ini."},{"type":"exclusion_note","text":"Jangan digunakan untuk karya komprehensif tentang bahasa dan sastra Indo-Arya Lainnya; kelaskan di nomor 491.49."},{"type":"note","text":"Kesusastraan Iran"}]'::jsonb,
            '[{"file":"Kelas 890-899.pdf","page":5,"raw_title":"891.49 Sastra Indo-Arya Lainnya"},{"file":"Kelas 899.221.pdf","page":5,"raw_title":"891.49 Sastra Indo-Arya Lainnya"}]'::jsonb,
            5,
            'Nuristani, Kafiri, Awadhi, Bagheli, Chattisgarhi, Fiji Hindi, Nepali, Pahari, Garhwali, Romani, Dardic, Pisacha, Kashmiri, Khowar,
Kohistani, Shina masuk ke kelas ini.
Jangan digunakan untuk karya komprehensif tentang bahasa dan sastra Indo-Arya Lainnya; kelaskan di nomor 491.49.
Kesusastraan Iran'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '891.51'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '891.51',
            'Sastra Persia Kuno',
            NULL,
            '891.51 Sastra Persia Kuno',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '891.5' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kesusastraan Indo-Eropa Timur dan Celtic"},{"type":"note","text":"Tambahkan pada nomor dasar 891.51 notasi dari Tabel 3 ."},{"type":"example","text":"Contoh: puisi Persia Kuno 891.511, drama Persia Kuno 891.512, fiksi Persia Kuno 891.513, esai Persia Kuno 891.514, pidato Persia"},{"type":"note","text":"Kuno 891.515, surat-surat Persia Kuno 891.516, humor dan satire Persia Kuno 891.517, aneka ragam karya tulis Persia Kuno 891.518."},{"type":"exclusion_note","text":"Jangan digunakan untuk karya komprehensif tentang bahasa dan sastra Persia Kuno; kelaskan di nomor 491.51."}]'::jsonb,
            '[{"file":"Kelas 890-899.pdf","page":5,"raw_title":"891.51 Sastra Persia Kuno"},{"file":"Kelas 899.221.pdf","page":5,"raw_title":"891.51 Sastra Persia Kuno"}]'::jsonb,
            5,
            'Tambahkan pada nomor dasar 891.51 notasi dari Tabel 3 .
Contoh: puisi Persia Kuno 891.511, drama Persia Kuno 891.512, fiksi Persia Kuno 891.513, esai Persia Kuno 891.514, pidato Persia
Kuno 891.515, surat-surat Persia Kuno 891.516, humor dan satire Persia Kuno 891.517, aneka ragam karya tulis Persia Kuno 891.518.
Jangan digunakan untuk karya komprehensif tentang bahasa dan sastra Persia Kuno; kelaskan di nomor 491.51.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '891.55'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '891.55',
            'Sastra Persia Modern, Sastra Farsi',
            NULL,
            '891.55 Sastra Persia Modern, Sastra Farsi',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '891.5' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kesusastraan Indo-Eropa Timur dan Celtic"},{"type":"note","text":"Tambahkan pada nomor dasar 891.55 notasi dari Tabel 3 ."},{"type":"example","text":"Contoh: puisi Persia Modern 891.551, drama Persia Modern 891.552, fiksi Persia Modern 891.553, esai Persia Modern 891.554, pidato"},{"type":"note","text":"Persia Modern 891.555, surat-surat Persia Modern 891.556, humor dan satire Persia Modern 891.557, aneka ragam karya tulis Persia"},{"type":"note","text":"Modern 891.558."},{"type":"exclusion_note","text":"Jangan digunakan untuk karya komprehensif tentang bahasa dan sastra Persia Modern; kelaskan di nomor 491.55."}]'::jsonb,
            '[{"file":"Kelas 890-899.pdf","page":5,"raw_title":"891.55 Sastra Persia Modern, Sastra Farsi"},{"file":"Kelas 899.221.pdf","page":5,"raw_title":"891.55 Sastra Persia Modern, Sastra Farsi"}]'::jsonb,
            5,
            'Tambahkan pada nomor dasar 891.55 notasi dari Tabel 3 .
Contoh: puisi Persia Modern 891.551, drama Persia Modern 891.552, fiksi Persia Modern 891.553, esai Persia Modern 891.554, pidato
Persia Modern 891.555, surat-surat Persia Modern 891.556, humor dan satire Persia Modern 891.557, aneka ragam karya tulis Persia
Modern 891.558.
Jangan digunakan untuk karya komprehensif tentang bahasa dan sastra Persia Modern; kelaskan di nomor 491.55.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '891.57'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '891.57',
            'Sastra Tajik',
            NULL,
            '891.57 Sastra Tajik',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '891.5' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kesusastraan Indo-Eropa Timur dan Celtic"},{"type":"note","text":"Tambahkan pada nomor dasar 891.57 notasi dari Tabel 3 ."},{"type":"example","text":"Contoh: puisi Tajik 891.571, drama Tajik 891.572, fiksi Tajik 891.573, esai Tajik 891.574, pidato Tajik 891.575, surat-surat Tajik 891.576,"},{"type":"note","text":"humor dan satire Tajik 891.577, aneka ragam karya tulis Tajik 891.578."},{"type":"exclusion_note","text":"Jangan digunakan untuk karya komprehensif tentang bahasa dan sastra Tajik; kelaskan di nomor 491.57."}]'::jsonb,
            '[{"file":"Kelas 890-899.pdf","page":6,"raw_title":"891.57 Sastra Tajik"},{"file":"Kelas 899.221.pdf","page":6,"raw_title":"891.57 Sastra Tajik"}]'::jsonb,
            6,
            'Tambahkan pada nomor dasar 891.57 notasi dari Tabel 3 .
Contoh: puisi Tajik 891.571, drama Tajik 891.572, fiksi Tajik 891.573, esai Tajik 891.574, pidato Tajik 891.575, surat-surat Tajik 891.576,
humor dan satire Tajik 891.577, aneka ragam karya tulis Tajik 891.578.
Jangan digunakan untuk karya komprehensif tentang bahasa dan sastra Tajik; kelaskan di nomor 491.57.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '891.62'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '891.62',
            'Sastra Irlandia Gaelik',
            NULL,
            '891.62 Sastra Irlandia Gaelik',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '891.6' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kesusastraan Indo-Eropa Timur dan Celtic"},{"type":"note","text":"Tambahkan pada nomor dasar 891.62 notasi dari Tabel 3 ."},{"type":"example","text":"Contoh: puisi Irlandia Gaelik 891.621, drama Irlandia Gaelik 891.622, fiksi Irlandia Gaelik 891.623, esai Irlandia Gaelik 891.624, pidato"},{"type":"note","text":"Irlandia Gaelik 891.625, surat-surat Irlandia Gaelik 891.626, humor dan satire Irlandia Gaelik 891.627, aneka ragam karya tulis Irlandia"},{"type":"note","text":"Gaelik 891.628."},{"type":"exclusion_note","text":"Jangan digunakan untuk sastra Irlandia berbahasa Inggris; kelaskan di nomor 828.9915 atau nomor opsional Ir820."},{"type":"exclusion_note","text":"Jangan digunakan untuk karya komprehensif tentang bahasa dan sastra Irlandia Gaelik; kelaskan di nomor 491.62."}]'::jsonb,
            '[{"file":"Kelas 890-899.pdf","page":7,"raw_title":"891.62 Sastra Irlandia Gaelik"},{"file":"Kelas 899.221.pdf","page":7,"raw_title":"891.62 Sastra Irlandia Gaelik"}]'::jsonb,
            7,
            'Tambahkan pada nomor dasar 891.62 notasi dari Tabel 3 .
Contoh: puisi Irlandia Gaelik 891.621, drama Irlandia Gaelik 891.622, fiksi Irlandia Gaelik 891.623, esai Irlandia Gaelik 891.624, pidato
Irlandia Gaelik 891.625, surat-surat Irlandia Gaelik 891.626, humor dan satire Irlandia Gaelik 891.627, aneka ragam karya tulis Irlandia
Gaelik 891.628.
Jangan digunakan untuk sastra Irlandia berbahasa Inggris; kelaskan di nomor 828.9915 atau nomor opsional Ir820.
Jangan digunakan untuk karya komprehensif tentang bahasa dan sastra Irlandia Gaelik; kelaskan di nomor 491.62.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '891.63'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '891.63',
            'Sastra Skotlandia Gaelik',
            NULL,
            '891.63 Sastra Skotlandia Gaelik',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '891.6' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kesusastraan Indo-Eropa Timur dan Celtic"},{"type":"note","text":"Tambahkan pada nomor dasar 891.63 notasi dari Tabel 3 ."},{"type":"example","text":"Contoh: puisi Skotlandia Gaelik 891.631, drama Skotlandia Gaelik 891.632, fiksi Skotlandia Gaelik 891.633, esai Skotlandia Gaelik"},{"type":"note","text":"891.634, pidato Skotlandia Gaelik 891.635, surat-surat Skotlandia Gaelik 891.636, humor dan satire Skotlandia Gaelik 891.637, aneka"},{"type":"note","text":"ragam karya tulis Skotlandia Gaelik 891.638."},{"type":"exclusion_note","text":"Jangan digunakan untuk sastra Skotlandia berbahasa Inggris; kelaskan di nomor 828.9911 atau nomor opsional S820."},{"type":"exclusion_note","text":"Jangan digunakan untuk karya komprehensif tentang bahasa dan sastra Skotandia Gaelik; kelaskan di nomor 491.63."}]'::jsonb,
            '[{"file":"Kelas 890-899.pdf","page":7,"raw_title":"891.63 Sastra Skotlandia Gaelik"},{"file":"Kelas 899.221.pdf","page":7,"raw_title":"891.63 Sastra Skotlandia Gaelik"}]'::jsonb,
            7,
            'Tambahkan pada nomor dasar 891.63 notasi dari Tabel 3 .
Contoh: puisi Skotlandia Gaelik 891.631, drama Skotlandia Gaelik 891.632, fiksi Skotlandia Gaelik 891.633, esai Skotlandia Gaelik
891.634, pidato Skotlandia Gaelik 891.635, surat-surat Skotlandia Gaelik 891.636, humor dan satire Skotlandia Gaelik 891.637, aneka
ragam karya tulis Skotlandia Gaelik 891.638.
Jangan digunakan untuk sastra Skotlandia berbahasa Inggris; kelaskan di nomor 828.9911 atau nomor opsional S820.
Jangan digunakan untuk karya komprehensif tentang bahasa dan sastra Skotandia Gaelik; kelaskan di nomor 491.63.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '891.64'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '891.64',
            'Sastra Manx',
            NULL,
            '891.64 Sastra Manx',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '891.6' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kesusastraan Indo-Eropa Timur dan Celtic"},{"type":"note","text":"Tambahkan pada nomor dasar 891.64 notasi dari Tabel 3 ."},{"type":"example","text":"Contoh: puisi Manx 891.641, drama Manx 891.642, fiksi Manx 891.643, esai Manx 891.644, pidato Manx 891.645, surat-surat Manx"},{"type":"note","text":"891.646, humor dan satire Manx 891.647, aneka ragam karya tulis Manx 891.648."},{"type":"exclusion_note","text":"Jangan digunakan untuk karya komprehensif tentang bahasa dan sastra Manx; kelaskan di nomor 491.64."}]'::jsonb,
            '[{"file":"Kelas 890-899.pdf","page":7,"raw_title":"891.64 Sastra Manx"},{"file":"Kelas 899.221.pdf","page":7,"raw_title":"891.64 Sastra Manx"}]'::jsonb,
            7,
            'Tambahkan pada nomor dasar 891.64 notasi dari Tabel 3 .
Contoh: puisi Manx 891.641, drama Manx 891.642, fiksi Manx 891.643, esai Manx 891.644, pidato Manx 891.645, surat-surat Manx
891.646, humor dan satire Manx 891.647, aneka ragam karya tulis Manx 891.648.
Jangan digunakan untuk karya komprehensif tentang bahasa dan sastra Manx; kelaskan di nomor 491.64.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '891.66'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '891.66',
            'Sastra Wales',
            NULL,
            '891.66 Sastra Wales',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '891.6' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kesusastraan Indo-Eropa Timur dan Celtic"},{"type":"note","text":"Tambahkan pada nomor dasar 891.66 notasi dari Tabel 3 ."},{"type":"example","text":"Contoh: puisi Wales 891.661, drama Wales 891.662, fiksi Wales 891.663, esai Wales 891.664, pidato Wales 891.665, surat-surat Wales"},{"type":"note","text":"891.666, humor dan satire Wales 891.667, aneka ragam karya tulis Wales 891.668."},{"type":"exclusion_note","text":"Jangan digunakan untuk sastra Wales berbahasa Inggris; kelaskan dii nomor 828.9929 atau nomor opsional Wi820."},{"type":"exclusion_note","text":"Jangan digunakan untuk karya komprehensif tentang bahasa dan sastra Wales; kelaskan di nomor 491.66."}]'::jsonb,
            '[{"file":"Kelas 890-899.pdf","page":7,"raw_title":"891.66 Sastra Wales"},{"file":"Kelas 899.221.pdf","page":7,"raw_title":"891.66 Sastra Wales"}]'::jsonb,
            7,
            'Tambahkan pada nomor dasar 891.66 notasi dari Tabel 3 .
Contoh: puisi Wales 891.661, drama Wales 891.662, fiksi Wales 891.663, esai Wales 891.664, pidato Wales 891.665, surat-surat Wales
891.666, humor dan satire Wales 891.667, aneka ragam karya tulis Wales 891.668.
Jangan digunakan untuk sastra Wales berbahasa Inggris; kelaskan dii nomor 828.9929 atau nomor opsional Wi820.
Jangan digunakan untuk karya komprehensif tentang bahasa dan sastra Wales; kelaskan di nomor 491.66.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '891.67'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '891.67',
            'Sastra Cornish',
            NULL,
            '891.67 Sastra Cornish',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '891.6' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kesusastraan Indo-Eropa Timur dan Celtic"},{"type":"note","text":"Tambahkan pada nomor dasar 891.67 notasi dari Tabel 3 ."},{"type":"example","text":"Contoh: puisi Cornish 891.671, drama Cornish 891.672, fiksi Cornish 891.673, esai Cornish 891.674, pidato Cornish 891.675, surat-"},{"type":"note","text":"surat Cornish 891.676, humor dan satire Cornish 891.677, aneka ragam karya tulis Cornish 891.678."},{"type":"exclusion_note","text":"Jangan digunakan untuk karya komprehensif tentang bahasa dan sastra Cornish; kelaskan di nomor 491.67."}]'::jsonb,
            '[{"file":"Kelas 890-899.pdf","page":8,"raw_title":"891.67 Sastra Cornish"},{"file":"Kelas 899.221.pdf","page":8,"raw_title":"891.67 Sastra Cornish"}]'::jsonb,
            8,
            'Tambahkan pada nomor dasar 891.67 notasi dari Tabel 3 .
Contoh: puisi Cornish 891.671, drama Cornish 891.672, fiksi Cornish 891.673, esai Cornish 891.674, pidato Cornish 891.675, surat-
surat Cornish 891.676, humor dan satire Cornish 891.677, aneka ragam karya tulis Cornish 891.678.
Jangan digunakan untuk karya komprehensif tentang bahasa dan sastra Cornish; kelaskan di nomor 491.67.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '891.68'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '891.68',
            'Sastra Breton',
            NULL,
            '891.68 Sastra Breton',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '891.6' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kesusastraan Indo-Eropa Timur dan Celtic"},{"type":"note","text":"Tambahkan pada nomor dasar 891.68 notasi dari Tabel 3 ."},{"type":"example","text":"Contoh: puisi Bexton 891.681, drama Bexton 891.682, fiksi Bexton 891.683, esai Bexton 891.684, pidato Bexton 891.685, surat-surat"},{"type":"note","text":"Bexton 891.686, humor dan satire Bexton 891.687, aneka ragam karya tulis Bexton 891.688."},{"type":"exclusion_note","text":"Jangan digunakan untuk karya komprehensif tentang bahasa dan sastra Brexton; kelaskan di nomor 491.68."},{"type":"note","text":"Kesusastraan Rusia dan Kesusastraan Slav Timur"}]'::jsonb,
            '[{"file":"Kelas 890-899.pdf","page":8,"raw_title":"891.68 Sastra Breton"},{"file":"Kelas 899.221.pdf","page":8,"raw_title":"891.68 Sastra Breton"}]'::jsonb,
            8,
            'Tambahkan pada nomor dasar 891.68 notasi dari Tabel 3 .
Contoh: puisi Bexton 891.681, drama Bexton 891.682, fiksi Bexton 891.683, esai Bexton 891.684, pidato Bexton 891.685, surat-surat
Bexton 891.686, humor dan satire Bexton 891.687, aneka ragam karya tulis Bexton 891.688.
Jangan digunakan untuk karya komprehensif tentang bahasa dan sastra Brexton; kelaskan di nomor 491.68.
Kesusastraan Rusia dan Kesusastraan Slav Timur'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '891.79'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '891.79',
            'Sastra Ukraina',
            NULL,
            '891.79 Sastra Ukraina',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '891.7' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kesusastraan Indo-Eropa Timur dan Celtic"},{"type":"exclusion_note","text":"Jangan digunakan untuk karya komprehensif tentang bahasa dan sastra Ukraina; kelaskan di nomor 491.79."}]'::jsonb,
            '[{"file":"Kelas 890-899.pdf","page":9,"raw_title":"891.79 Sastra Ukraina"},{"file":"Kelas 899.221.pdf","page":9,"raw_title":"891.79 Sastra Ukraina"}]'::jsonb,
            9,
            'Jangan digunakan untuk karya komprehensif tentang bahasa dan sastra Ukraina; kelaskan di nomor 491.79.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '891.81'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '891.81',
            'Sastra Bulgaria dan Sastra Slavia Selatan',
            NULL,
            '891.81 Sastra Bulgaria dan Sastra Slavia Selatan',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '891.8' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kesusastraan Indo-Eropa Timur dan Celtic"},{"type":"note","text":"Tambahkan pada nomor dasar 891.81 notasi dari Tabel 3 ."},{"type":"example","text":"Contoh: puisi Bulgaria 891.811, drama Bulgaria 891.812, fiksi Bulgaria 891.813, esai Bulgaria 891.814, pidato Bulgaria 891.815, surat-"},{"type":"note","text":"surat Bulgaria 891.816, humor dan satire Bulgaria 891.817, aneka ragam karya tulis Bulgaria 891.818."}]'::jsonb,
            '[{"file":"Kelas 890-899.pdf","page":9,"raw_title":"891.81 Sastra Bulgaria dan Sastra Slavia Selatan"},{"file":"Kelas 899.221.pdf","page":9,"raw_title":"891.81 Sastra Bulgaria dan Sastra Slavia Selatan"}]'::jsonb,
            9,
            'Tambahkan pada nomor dasar 891.81 notasi dari Tabel 3 .
Contoh: puisi Bulgaria 891.811, drama Bulgaria 891.812, fiksi Bulgaria 891.813, esai Bulgaria 891.814, pidato Bulgaria 891.815, surat-
surat Bulgaria 891.816, humor dan satire Bulgaria 891.817, aneka ragam karya tulis Bulgaria 891.818.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '891.82'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '891.82',
            'Sastra Serbia',
            NULL,
            '891.82 Sastra Serbia',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '891.8' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kesusastraan Indo-Eropa Timur dan Celtic"},{"type":"note","text":"Tambahkan pada nomor dasar 891.82 notasi dari Tabel 3 ."},{"type":"example","text":"Contoh: puisi Serbia 891.821, drama Serbia 891.822, fiksi Serbia 891.823, esai Serbia 891.824, pidato Serbia 891.825, surat-surat"},{"type":"note","text":"Serbia 891.826, humor dan satire Serbia 891.827, aneka ragam karya tulis Serbia 891.828."},{"type":"exclusion_note","text":"Jangan digunakan untuk karya komprehensif tentang bahasa dan sastra Serbia; kelaskan di nomor 491.82."}]'::jsonb,
            '[{"file":"Kelas 890-899.pdf","page":10,"raw_title":"891.82 Sastra Serbia"},{"file":"Kelas 899.221.pdf","page":10,"raw_title":"891.82 Sastra Serbia"}]'::jsonb,
            10,
            'Tambahkan pada nomor dasar 891.82 notasi dari Tabel 3 .
Contoh: puisi Serbia 891.821, drama Serbia 891.822, fiksi Serbia 891.823, esai Serbia 891.824, pidato Serbia 891.825, surat-surat
Serbia 891.826, humor dan satire Serbia 891.827, aneka ragam karya tulis Serbia 891.828.
Jangan digunakan untuk karya komprehensif tentang bahasa dan sastra Serbia; kelaskan di nomor 491.82.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '891.83'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '891.83',
            'Sastra Kroasia',
            NULL,
            '891.83 Sastra Kroasia',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '891.8' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kesusastraan Indo-Eropa Timur dan Celtic"},{"type":"note","text":"Tambahkan pada nomor dasar 891.83 notasi dari Tabel 3 ."},{"type":"example","text":"Contoh: puisi Kroasia 891.831, drama Kroasia 891.832, fiksi Kroasia 891.833, esai Kroasia 891.834, pidato Kroasia 891.835, surat-"},{"type":"note","text":"surat Kroasia 891.836, humor dan satire Kroasia 891.837, aneka ragam karya tulis Kroasia 891.838."},{"type":"exclusion_note","text":"Jangan digunakan untuk karya komprehensif tentang bahasa dan sastra Kroasia; kelaskan di nomor 491.83."}]'::jsonb,
            '[{"file":"Kelas 890-899.pdf","page":10,"raw_title":"891.83 Sastra Kroasia"},{"file":"Kelas 899.221.pdf","page":10,"raw_title":"891.83 Sastra Kroasia"}]'::jsonb,
            10,
            'Tambahkan pada nomor dasar 891.83 notasi dari Tabel 3 .
Contoh: puisi Kroasia 891.831, drama Kroasia 891.832, fiksi Kroasia 891.833, esai Kroasia 891.834, pidato Kroasia 891.835, surat-
surat Kroasia 891.836, humor dan satire Kroasia 891.837, aneka ragam karya tulis Kroasia 891.838.
Jangan digunakan untuk karya komprehensif tentang bahasa dan sastra Kroasia; kelaskan di nomor 491.83.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '891.84'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '891.84',
            'Sastra Slovenia',
            NULL,
            '891.84 Sastra Slovenia',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '891.8' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kesusastraan Indo-Eropa Timur dan Celtic"},{"type":"note","text":"Tambahkan pada nomor dasar 891.84 notasi dari Tabel 3 ."},{"type":"example","text":"Contoh: puisi Slovenia 891.841, drama Slovenia 891.842, fiksi Slovenia 891.843, esai Slovenia 891.844, pidato Slovenia 891.845,"},{"type":"note","text":"surat-surat Slovenia 891.846, humor dan satire Slovenia 891.847, aneka ragam karya tulis Slovenia 891.848."},{"type":"exclusion_note","text":"Jangan digunakan untuk karya komprehensif tentang bahasa dan sastra Slovenia; kelaskan di nomor 491.84."}]'::jsonb,
            '[{"file":"Kelas 890-899.pdf","page":10,"raw_title":"891.84 Sastra Slovenia"},{"file":"Kelas 899.221.pdf","page":10,"raw_title":"891.84 Sastra Slovenia"}]'::jsonb,
            10,
            'Tambahkan pada nomor dasar 891.84 notasi dari Tabel 3 .
Contoh: puisi Slovenia 891.841, drama Slovenia 891.842, fiksi Slovenia 891.843, esai Slovenia 891.844, pidato Slovenia 891.845,
surat-surat Slovenia 891.846, humor dan satire Slovenia 891.847, aneka ragam karya tulis Slovenia 891.848.
Jangan digunakan untuk karya komprehensif tentang bahasa dan sastra Slovenia; kelaskan di nomor 491.84.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '891.85'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '891.85',
            'Sastra Polandia dan Sastra Slavia Barat',
            NULL,
            '891.85 Sastra Polandia dan Sastra Slavia Barat',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '891.8' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kesusastraan Indo-Eropa Timur dan Celtic"},{"type":"note","text":"Tambahkan pada nomor dasar 891.85 notasi dari Tabel 3 ."},{"type":"example","text":"Contoh: puisi Polandia 891.851, drama Polandia 891.852, fiksi Polandia 891.853, esai Polandia 891.854, pidato Polandia 891.855,"},{"type":"note","text":"surat-surat Polandia 891.856, humor dan satire Polandia 891.857, aneka ragam karya tulis Polandia 891.858."},{"type":"exclusion_note","text":"Jangan digunakan untuk karya komprehensif tentang bahasa dan sastra Polandia dan Slavia Barat; kelaskan di nomor 491.85."}]'::jsonb,
            '[{"file":"Kelas 890-899.pdf","page":11,"raw_title":"891.85 Sastra Polandia dan Sastra Slavia Barat"},{"file":"Kelas 899.221.pdf","page":11,"raw_title":"891.85 Sastra Polandia dan Sastra Slavia Barat"}]'::jsonb,
            11,
            'Tambahkan pada nomor dasar 891.85 notasi dari Tabel 3 .
Contoh: puisi Polandia 891.851, drama Polandia 891.852, fiksi Polandia 891.853, esai Polandia 891.854, pidato Polandia 891.855,
surat-surat Polandia 891.856, humor dan satire Polandia 891.857, aneka ragam karya tulis Polandia 891.858.
Jangan digunakan untuk karya komprehensif tentang bahasa dan sastra Polandia dan Slavia Barat; kelaskan di nomor 491.85.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '891.86'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '891.86',
            'Sastra Ceko',
            NULL,
            '891.86 Sastra Ceko',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '891.8' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kesusastraan Indo-Eropa Timur dan Celtic"},{"type":"note","text":"Tambahkan pada nomor dasar 891.86 notasi dari Tabel 3 ."},{"type":"example","text":"Contoh: puisi Ceko 891.861, drama Ceko 891.862, fiksi Ceko 891.863, esai Ceko 891.864, pidato Ceko 891.865, surat-surat Ceko"},{"type":"note","text":"891.866, humor dan satire Ceko 891.867, aneka ragam karya tulis Ceko 891.868."},{"type":"exclusion_note","text":"Jangan digunakan untuk karya komprehensif tentang bahasa dan sastra Ceko; kelaskan di nomor 491.86."}]'::jsonb,
            '[{"file":"Kelas 890-899.pdf","page":11,"raw_title":"891.86 Sastra Ceko"},{"file":"Kelas 899.221.pdf","page":11,"raw_title":"891.86 Sastra Ceko"}]'::jsonb,
            11,
            'Tambahkan pada nomor dasar 891.86 notasi dari Tabel 3 .
Contoh: puisi Ceko 891.861, drama Ceko 891.862, fiksi Ceko 891.863, esai Ceko 891.864, pidato Ceko 891.865, surat-surat Ceko
891.866, humor dan satire Ceko 891.867, aneka ragam karya tulis Ceko 891.868.
Jangan digunakan untuk karya komprehensif tentang bahasa dan sastra Ceko; kelaskan di nomor 491.86.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '891.87'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '891.87',
            'Sastra Slovakia',
            NULL,
            '891.87 Sastra Slovakia',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '891.8' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kesusastraan Indo-Eropa Timur dan Celtic"},{"type":"note","text":"Tambahkan pada nomor dasar 891.87 notasi dari Tabel 3 ."},{"type":"example","text":"Contoh: puisi Slovakia 891.871, drama Slovakia 891.872, fiksi Slovakia 891.873, esai Slovakia 891.874, pidato Slovakia 891.875, surat-"},{"type":"note","text":"surat Slovakia 891.876, humor dan satire Slovakia 891.877, aneka ragam karya tulis Slovakia 891.878."},{"type":"exclusion_note","text":"Jangan digunakan untuk karya komprehensif tentang bahasa dan sastra Slovakia; kelaskan di nomor 491.87."}]'::jsonb,
            '[{"file":"Kelas 890-899.pdf","page":11,"raw_title":"891.87 Sastra Slovakia"},{"file":"Kelas 899.221.pdf","page":11,"raw_title":"891.87 Sastra Slovakia"}]'::jsonb,
            11,
            'Tambahkan pada nomor dasar 891.87 notasi dari Tabel 3 .
Contoh: puisi Slovakia 891.871, drama Slovakia 891.872, fiksi Slovakia 891.873, esai Slovakia 891.874, pidato Slovakia 891.875, surat-
surat Slovakia 891.876, humor dan satire Slovakia 891.877, aneka ragam karya tulis Slovakia 891.878.
Jangan digunakan untuk karya komprehensif tentang bahasa dan sastra Slovakia; kelaskan di nomor 491.87.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '891.91'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '891.91',
            'Sastra Prusia Kuno',
            NULL,
            '891.91 Sastra Prusia Kuno',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '891.9' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kesusastraan Indo-Eropa Timur dan Celtic"},{"type":"note","text":"Tambahkan pada nomor dasar 891.91 notasi dari Tabel 3 ."},{"type":"example","text":"Contoh: puisi Prusia Kuno 891.911, drama Prusia Kuno 891.912, fiksi Prusia Kuno 891.913, esai Prusia Kuno 891.914, pidato Prusia"},{"type":"note","text":"Kuno 891.915, surat-surat Prusia Kuno 891.916, humor dan satire Prusia Kuno 891.917, aneka ragam karya tulis Prusia Kuno 891.918."},{"type":"exclusion_note","text":"Jangan digunakan untuk karya komprehensif tentang bahasa dan sastra Prusia Kuno; kelaskan di nomor 491.91."}]'::jsonb,
            '[{"file":"Kelas 890-899.pdf","page":11,"raw_title":"891.91 Sastra Prusia Kuno"},{"file":"Kelas 899.221.pdf","page":11,"raw_title":"891.91 Sastra Prusia Kuno"}]'::jsonb,
            11,
            'Tambahkan pada nomor dasar 891.91 notasi dari Tabel 3 .
Contoh: puisi Prusia Kuno 891.911, drama Prusia Kuno 891.912, fiksi Prusia Kuno 891.913, esai Prusia Kuno 891.914, pidato Prusia
Kuno 891.915, surat-surat Prusia Kuno 891.916, humor dan satire Prusia Kuno 891.917, aneka ragam karya tulis Prusia Kuno 891.918.
Jangan digunakan untuk karya komprehensif tentang bahasa dan sastra Prusia Kuno; kelaskan di nomor 491.91.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '891.92'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '891.92',
            'Sastra Lithuania',
            NULL,
            '891.92 Sastra Lithuania',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '891.9' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kesusastraan Indo-Eropa Timur dan Celtic"},{"type":"note","text":"Tambahkan pada nomor dasar 891.92 notasi dari Tabel 3 ."},{"type":"example","text":"Contoh: puisi Lithuania 891.921, drama Lithuania 891.922, fiksi Lithuania 891.923, esai Lithuania 891.924, pidato Lithuania 891.925,"},{"type":"note","text":"surat-surat Lithuania 891.926, humor dan satire Lithuania 891.927, aneka ragam karya tulis Lithuania 891.928."},{"type":"exclusion_note","text":"Jangan digunakan untuk karya komprehensif tentang bahasa dan sastra Lithuania; kelaskan di nomor 491.92."}]'::jsonb,
            '[{"file":"Kelas 890-899.pdf","page":12,"raw_title":"891.92 Sastra Lithuania"},{"file":"Kelas 899.221.pdf","page":12,"raw_title":"891.92 Sastra Lithuania"}]'::jsonb,
            12,
            'Tambahkan pada nomor dasar 891.92 notasi dari Tabel 3 .
Contoh: puisi Lithuania 891.921, drama Lithuania 891.922, fiksi Lithuania 891.923, esai Lithuania 891.924, pidato Lithuania 891.925,
surat-surat Lithuania 891.926, humor dan satire Lithuania 891.927, aneka ragam karya tulis Lithuania 891.928.
Jangan digunakan untuk karya komprehensif tentang bahasa dan sastra Lithuania; kelaskan di nomor 491.92.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '891.93'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '891.93',
            'Sastra Latvia',
            NULL,
            '891.93 Sastra Latvia',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '891.9' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kesusastraan Indo-Eropa Timur dan Celtic"},{"type":"note","text":"Tambahkan pada nomor dasar 891.93 notasi dari Tabel 3 ."},{"type":"example","text":"Contoh: puisi Latvia 891.931, drama Latvia 891.932, fiksi Latvia 891.933, esai Latvia 891.934, pidato Latvia 891.935, surat-surat Latvia"},{"type":"note","text":"891.936, humor dan satire Latvia 891.937, aneka ragam karya tulis Latvia 891.938."},{"type":"exclusion_note","text":"Jangan digunakan untuk karya komprehensif tentang bahasa dan sastra Latvia; kelaskan di nomor 491.93."}]'::jsonb,
            '[{"file":"Kelas 890-899.pdf","page":12,"raw_title":"891.93 Sastra Latvia"},{"file":"Kelas 899.221.pdf","page":12,"raw_title":"891.93 Sastra Latvia"}]'::jsonb,
            12,
            'Tambahkan pada nomor dasar 891.93 notasi dari Tabel 3 .
Contoh: puisi Latvia 891.931, drama Latvia 891.932, fiksi Latvia 891.933, esai Latvia 891.934, pidato Latvia 891.935, surat-surat Latvia
891.936, humor dan satire Latvia 891.937, aneka ragam karya tulis Latvia 891.938.
Jangan digunakan untuk karya komprehensif tentang bahasa dan sastra Latvia; kelaskan di nomor 491.93.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '891.99'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '891.99',
            'Sastra Indo-Eropa Lainnya',
            NULL,
            '891.99 Sastra Indo-Eropa Lainnya',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '891.9' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kesusastraan Indo-Eropa Timur dan Celtic"},{"type":"note","text":"Sastra Albania, sastra Armenia, sastra Tocharia, sastra Hittit masuk ke kelas ini."},{"type":"note","text":"Tambahkan pada nomor dasar 891.99 notasi dari Tabel 3 ."},{"type":"example","text":"Contoh: puisi Albania, Armenia, Tocharia, Hittit 891.991; drama Albania, Armenia, Tocharia, Hittit 891.992; fiksi Albania, Armenia,"},{"type":"note","text":"Tocharia, Hittit 891.993; esai Albania, Armenia, Tocharia, Hittit 891.994; pidato Albania, Armenia, Tocharia, Hittit 891.995; surat-surat"},{"type":"note","text":"Albania, Armenia, Tocharia, Hittit 891.996; humor dan satire Albania, Armenia, Tocharia, Hittit 891.997; aneka ragam karya tulis Albania,"},{"type":"note","text":"Armenia, Tocharia, Hittit 891.998."},{"type":"exclusion_note","text":"Jangan digunakan untuk karya komprehensif tentang bahasa dan sastra Indo-Eropa Lainnya; kelaskan di nomor 491.99."},{"type":"note","text":"Kesusastraan Afro-Asia"}]'::jsonb,
            '[{"file":"Kelas 890-899.pdf","page":12,"raw_title":"891.99 Sastra Indo-Eropa Lainnya"},{"file":"Kelas 899.221.pdf","page":12,"raw_title":"891.99 Sastra Indo-Eropa Lainnya"}]'::jsonb,
            12,
            'Sastra Albania, sastra Armenia, sastra Tocharia, sastra Hittit masuk ke kelas ini.
Tambahkan pada nomor dasar 891.99 notasi dari Tabel 3 .
Contoh: puisi Albania, Armenia, Tocharia, Hittit 891.991; drama Albania, Armenia, Tocharia, Hittit 891.992; fiksi Albania, Armenia,
Tocharia, Hittit 891.993; esai Albania, Armenia, Tocharia, Hittit 891.994; pidato Albania, Armenia, Tocharia, Hittit 891.995; surat-surat
Albania, Armenia, Tocharia, Hittit 891.996; humor dan satire Albania, Armenia, Tocharia, Hittit 891.997; aneka ragam karya tulis Albania,
Armenia, Tocharia, Hittit 891.998.
Jangan digunakan untuk karya komprehensif tentang bahasa dan sastra Indo-Eropa Lainnya; kelaskan di nomor 491.99.
Kesusastraan Afro-Asia'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '891.593'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '891.593',
            'Sastra Pashto, Sastra Afghan',
            NULL,
            '891.593 Sastra Pashto, Sastra Afghan',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '891.5' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kesusastraan Indo-Eropa Timur dan Celtic"},{"type":"note","text":"Tambahkan pada nomor dasar 891.593 notasi dari Tabel 3 ."},{"type":"example","text":"Contoh: puisi Pastho dan Afghan 891.5931, drama Pastho dan Afghan 891.5932, fiksi Pastho dan Afghan 891.5933, esai Pastho dan"},{"type":"note","text":"Afghan 891.5934, pidato Pastho dan Afghan 891.5935, surat-surat Pastho dan Afghan 891.5936, humor dan satire Pastho dan Afghan"},{"type":"note","text":"891.5937, aneka ragam karya tulis Pastho dan Afghan 891.5938."},{"type":"exclusion_note","text":"Jangan digunakan untuk karya komprehensif tentang bahasa dan sastra Afghan; kelaskan di nomor 491.593."}]'::jsonb,
            '[{"file":"Kelas 890-899.pdf","page":6,"raw_title":"891.593 Sastra Pashto, Sastra Afghan"},{"file":"Kelas 899.221.pdf","page":6,"raw_title":"891.593 Sastra Pashto, Sastra Afghan"}]'::jsonb,
            6,
            'Tambahkan pada nomor dasar 891.593 notasi dari Tabel 3 .
Contoh: puisi Pastho dan Afghan 891.5931, drama Pastho dan Afghan 891.5932, fiksi Pastho dan Afghan 891.5933, esai Pastho dan
Afghan 891.5934, pidato Pastho dan Afghan 891.5935, surat-surat Pastho dan Afghan 891.5936, humor dan satire Pastho dan Afghan
891.5937, aneka ragam karya tulis Pastho dan Afghan 891.5938.
Jangan digunakan untuk karya komprehensif tentang bahasa dan sastra Afghan; kelaskan di nomor 491.593.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '891.597'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '891.597',
            'Sastra Kurdi',
            NULL,
            '891.597 Sastra Kurdi',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '891.5' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kesusastraan Indo-Eropa Timur dan Celtic"},{"type":"note","text":"Sastra Kurmanji masuk ke kelas ini."},{"type":"note","text":"Tambahkan pada nomor dasar 891.597 notasi dari Tabel 3 ."},{"type":"example","text":"Contoh: puisi Kurdi 891.5971, drama Kurdi 891.5972, fiksi Kurdi 891.5973, esai Kurdi 891.5974, pidato Kurdi 891.5975, surat-surat"},{"type":"note","text":"Kurdi 891.5976, humor dan satire Kurdi 891.5977, aneka ragam karya tulis Kurdi 891.5978."},{"type":"exclusion_note","text":"Jangan digunakan untuk karya komprehensif tentang bahasa dan sastra Kurdi; kelaskan di nomor 491.597."},{"type":"note","text":"Kesusastraan Celtic"}]'::jsonb,
            '[{"file":"Kelas 890-899.pdf","page":6,"raw_title":"891.597 Sastra Kurdi"},{"file":"Kelas 899.221.pdf","page":6,"raw_title":"891.597 Sastra Kurdi"}]'::jsonb,
            6,
            'Sastra Kurmanji masuk ke kelas ini.
Tambahkan pada nomor dasar 891.597 notasi dari Tabel 3 .
Contoh: puisi Kurdi 891.5971, drama Kurdi 891.5972, fiksi Kurdi 891.5973, esai Kurdi 891.5974, pidato Kurdi 891.5975, surat-surat
Kurdi 891.5976, humor dan satire Kurdi 891.5977, aneka ragam karya tulis Kurdi 891.5978.
Jangan digunakan untuk karya komprehensif tentang bahasa dan sastra Kurdi; kelaskan di nomor 491.597.
Kesusastraan Celtic'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '892.79'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '892.79',
            'Sastra Maltese',
            NULL,
            '892.79 Sastra Maltese',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '892.7' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kesusastraan Indo-Eropa Timur dan Celtic"},{"type":"note","text":"Tambahkan pada nomor dasar 892.79 notasi dari Tabel 3 ."},{"type":"example","text":"Contoh: puisi Maltese 892.791, drama Maltese 892.792, fiksi Maltese 892.793, esai Maltese 892.794, pidato Maltese 892.795, surat-"},{"type":"note","text":"surat Maltese 892.796, humor dan satire Maltese 892.797, aneka ragam karya tulis Maltese 892.798."},{"type":"exclusion_note","text":"Jangan digunakan untuk karya komprehensif tentang bahasa dan sastra Maltese; kelaskan di nomor 492.79."}]'::jsonb,
            '[{"file":"Kelas 890-899.pdf","page":14,"raw_title":"892.79 Sastra Maltese"},{"file":"Kelas 899.221.pdf","page":14,"raw_title":"892.79 Sastra Maltese"}]'::jsonb,
            14,
            'Tambahkan pada nomor dasar 892.79 notasi dari Tabel 3 .
Contoh: puisi Maltese 892.791, drama Maltese 892.792, fiksi Maltese 892.793, esai Maltese 892.794, pidato Maltese 892.795, surat-
surat Maltese 892.796, humor dan satire Maltese 892.797, aneka ragam karya tulis Maltese 892.798.
Jangan digunakan untuk karya komprehensif tentang bahasa dan sastra Maltese; kelaskan di nomor 492.79.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '891.439'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '891.439',
            'Sastra Urdu',
            NULL,
            '891.439 Sastra Urdu',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '891.43' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kesusastraan Indo-Eropa Timur dan Celtic"},{"type":"note","text":"Tambahkan pada nomor dasar 891.439 notasi dari Tabel 3 ."},{"type":"example","text":"Contoh: puisi Urdu 891.4391, drama Urdu 891.4392, fiksi Urdu 891.4393, esai Urdu 891.4394, pidato Urdu 891.4395, surat-surat Urdu"},{"type":"note","text":"891.4396, humor dan satire Urdu 891.4397, aneka ragam karya tulis Urdu 891.4398."},{"type":"exclusion_note","text":"Jangan digunakan untuk karya komprehensif tentang bahasa dan sastra Urdu; kelaskan di nomor 491.439."}]'::jsonb,
            '[{"file":"Kelas 890-899.pdf","page":3,"raw_title":"891.439 Sastra Urdu"},{"file":"Kelas 899.221.pdf","page":3,"raw_title":"891.439 Sastra Urdu"}]'::jsonb,
            3,
            'Tambahkan pada nomor dasar 891.439 notasi dari Tabel 3 .
Contoh: puisi Urdu 891.4391, drama Urdu 891.4392, fiksi Urdu 891.4393, esai Urdu 891.4394, pidato Urdu 891.4395, surat-surat Urdu
891.4396, humor dan satire Urdu 891.4397, aneka ragam karya tulis Urdu 891.4398.
Jangan digunakan untuk karya komprehensif tentang bahasa dan sastra Urdu; kelaskan di nomor 491.439.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '891.799'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '891.799',
            'Sastra Belarusia',
            NULL,
            '891.799 Sastra Belarusia',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '891.79' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kesusastraan Indo-Eropa Timur dan Celtic"},{"type":"note","text":"Tambahkan pada nomor dasar 891.799 notasi dari Tabel 3 ."},{"type":"example","text":"Contoh: puisi Belarusia 891.7991, drama Belarusia 891.7992, fiksi Belarusia 891.7993, esai Belarusia 891.7994, pidato Belarusia"},{"type":"note","text":"891.7995, surat-surat Belarusia 891.7996, humor dan satire Belarusia 891.7997, aneka ragam karya tulis Belarusia 891.7998."},{"type":"exclusion_note","text":"Jangan digunakan untuk karya komprehensif tentang bahasa dan sastra Belarusia; kelaskan di nomor 491.799."}]'::jsonb,
            '[{"file":"Kelas 890-899.pdf","page":9,"raw_title":"891.799 Sastra Belarusia"},{"file":"Kelas 899.221.pdf","page":9,"raw_title":"891.799 Sastra Belarusia"}]'::jsonb,
            9,
            'Tambahkan pada nomor dasar 891.799 notasi dari Tabel 3 .
Contoh: puisi Belarusia 891.7991, drama Belarusia 891.7992, fiksi Belarusia 891.7993, esai Belarusia 891.7994, pidato Belarusia
891.7995, surat-surat Belarusia 891.7996, humor dan satire Belarusia 891.7997, aneka ragam karya tulis Belarusia 891.7998.
Jangan digunakan untuk karya komprehensif tentang bahasa dan sastra Belarusia; kelaskan di nomor 491.799.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '891.819'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '891.819',
            'Sastra Macedonia',
            NULL,
            '891.819 Sastra Macedonia',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '891.81' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kesusastraan Indo-Eropa Timur dan Celtic"},{"type":"note","text":"Tambahkan pada nomor dasar 891.819 notasi dari Tabel 3 ."},{"type":"example","text":"Contoh: puisi Macedonia 891.8191, drama Macedonia 891.8192, fiksi Macedonia 891.8193, esai Macedonia 891.8194, pidato"},{"type":"note","text":"Macedonia 891.8195, surat-surat Macedonia 891.8196, humor dan satire Macedonia 891.8197, aneka ragam karya tulis Macedonia"},{"type":"note","text":"891.8198."},{"type":"exclusion_note","text":"Jangan digunakan untuk karya komprehensif tentang bahasa dan sastra Macedonia; kelaskan di nomor 491.819."}]'::jsonb,
            '[{"file":"Kelas 890-899.pdf","page":9,"raw_title":"891.819 Sastra Macedonia"},{"file":"Kelas 899.221.pdf","page":9,"raw_title":"891.819 Sastra Macedonia"}]'::jsonb,
            9,
            'Tambahkan pada nomor dasar 891.819 notasi dari Tabel 3 .
Contoh: puisi Macedonia 891.8191, drama Macedonia 891.8192, fiksi Macedonia 891.8193, esai Macedonia 891.8194, pidato
Macedonia 891.8195, surat-surat Macedonia 891.8196, humor dan satire Macedonia 891.8197, aneka ragam karya tulis Macedonia
891.8198.
Jangan digunakan untuk karya komprehensif tentang bahasa dan sastra Macedonia; kelaskan di nomor 491.819.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '891.839'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '891.839',
            'Sastra Bosnia',
            NULL,
            '891.839 Sastra Bosnia',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '891.83' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kesusastraan Indo-Eropa Timur dan Celtic"},{"type":"note","text":"Tambahkan pada nomor dasar 891.839 notasi dari Tabel 3 ."},{"type":"example","text":"Contoh: puisi Bosnia 891.8391, drama Bosnia 891.8392, fiksi Bosnia 891.8393, esai Bosnia 891.8394, pidato Bosnia 891.8395, surat-"},{"type":"note","text":"surat Bosnia 891.8396, humor dan satire Bosnia 891.8397, aneka ragam karya tulis Bosnia 891.8398."},{"type":"exclusion_note","text":"Jangan digunakan untuk karya komprehensif tentang bahasa dan sastra Bosnia; kelaskan di nomor 491.839."}]'::jsonb,
            '[{"file":"Kelas 890-899.pdf","page":10,"raw_title":"891.839 Sastra Bosnia"},{"file":"Kelas 899.221.pdf","page":10,"raw_title":"891.839 Sastra Bosnia"}]'::jsonb,
            10,
            'Tambahkan pada nomor dasar 891.839 notasi dari Tabel 3 .
Contoh: puisi Bosnia 891.8391, drama Bosnia 891.8392, fiksi Bosnia 891.8393, esai Bosnia 891.8394, pidato Bosnia 891.8395, surat-
surat Bosnia 891.8396, humor dan satire Bosnia 891.8397, aneka ragam karya tulis Bosnia 891.8398.
Jangan digunakan untuk karya komprehensif tentang bahasa dan sastra Bosnia; kelaskan di nomor 491.839.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    RAISE NOTICE 'DDC 890–894 (Kesusastraan Indo-Eropa Lain, Semit, Afro-Asiatik & Altaik) Selesai: % baru dimasukkan, % dilewati.', v_inserted_count, v_skipped_count;
END $$;
