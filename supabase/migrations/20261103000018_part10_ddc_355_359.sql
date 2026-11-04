-- ====================================================================
-- Maktabah Elektronik — DDC 355–359 (Ilmu Kemiliteran & Pertahanan) (Bagian 10 dari 16)
-- Total Entri: 121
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
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '357.1'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '357.1',
            'Pasukan Berkuda',
            NULL,
            '357.1 Pasukan Berkuda',
            2,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '300' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Administrasi Negara dan Ilmu Kemiliteran"}]'::jsonb,
            '[{"file":"Kelas 350-359.pdf","page":29,"raw_title":"357.1 Pasukan Berkuda"}]'::jsonb,
            29,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '355'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '355',
            'Ilmu Kemiliteran, Ilmu Militer, Angkatan Bersenjata, Ketentaraan',
            NULL,
            '355 Ilmu Kemiliteran, Ilmu Militer, Angkatan Bersenjata, Ketentaraan',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '350' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Administrasi Negara dan Ilmu Kemiliteran"},{"type":"note","text":"Ilmu perang masuk ke kelas ini."},{"type":"exclusion_note","text":"Jangan digunakan untuk karya komprehensif tentang perang; kelaskan di 355.02."}]'::jsonb,
            '[{"file":"Kelas 350-359.pdf","page":18,"raw_title":"355 Ilmu Kemiliteran, Ilmu Militer, Angkatan Bersenjata, Ketentaraan"}]'::jsonb,
            18,
            'Ilmu perang masuk ke kelas ini.
Jangan digunakan untuk karya komprehensif tentang perang; kelaskan di 355.02.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '356'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '356',
            'Angkatan Darat',
            NULL,
            '356 Angkatan Darat',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '350' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Administrasi Negara dan Ilmu Kemiliteran"},{"type":"note","text":"Pasukan tempur di darat masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 350-359.pdf","page":28,"raw_title":"356 Angkatan Darat"}]'::jsonb,
            28,
            'Pasukan tempur di darat masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '358'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '358',
            'Pasukan Khusus Lainnya',
            NULL,
            '358 Pasukan Khusus Lainnya',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '350' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Administrasi Negara dan Ilmu Kemiliteran"},{"type":"note","text":"Pasukan lapis baja, pasukan penjinak bom, penjinak bahan peledak/jihandak, zeni tempur, zeni perusak masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 350-359.pdf","page":29,"raw_title":"358 Pasukan Khusus Lainnya"}]'::jsonb,
            29,
            'Pasukan lapis baja, pasukan penjinak bom, penjinak bahan peledak/jihandak, zeni tempur, zeni perusak masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '359'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '359',
            'Angkatan Laut',
            NULL,
            '359 Angkatan Laut',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '350' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Administrasi Negara dan Ilmu Kemiliteran"},{"type":"note","text":"Pasukan tempur di laut masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 350-359.pdf","page":29,"raw_title":"359 Angkatan Laut"}]'::jsonb,
            29,
            'Pasukan tempur di laut masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '355.001'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '355.001',
            'Filsafat dan Teori Ilmu Kemiliteran, Filsafat dan Teori Perang',
            NULL,
            '355.001 Filsafat dan Teori Ilmu Kemiliteran, Filsafat dan Teori Perang',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '355' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Administrasi Negara dan Ilmu Kemiliteran"}]'::jsonb,
            '[{"file":"Kelas 350-359.pdf","page":18,"raw_title":"355.001 Filsafat dan Teori Ilmu Kemiliteran, Filsafat dan Teori Perang"}]'::jsonb,
            18,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '355.1'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '355.1',
            'Tata Cara Kemiliteran',
            NULL,
            '355.1 Tata Cara Kemiliteran',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '355' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Administrasi Negara dan Ilmu Kemiliteran"}]'::jsonb,
            '[{"file":"Kelas 350-359.pdf","page":22,"raw_title":"355.1 Tata Cara Kemiliteran"}]'::jsonb,
            22,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '355.001 - 355.009'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '355.001 - 355.009',
            'Subdivisi Standar dari Ilmu Kemiliteran',
            NULL,
            '355.001 - 355.009 Subdivisi Standar dari Ilmu Kemiliteran',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '355' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'number_range',
            'verified',
            'pending',
            TRUE,
            FALSE,
            '[{"type":"group_header","text":"Administrasi Negara dan Ilmu Kemiliteran"}]'::jsonb,
            '[{"file":"Kelas 350-359.pdf","page":18,"raw_title":"355.001 - 355.009 Subdivisi Standar dari Ilmu Kemiliteran"}]'::jsonb,
            18,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '355.02'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '355.02',
            'Perang Militer, Peperangan',
            NULL,
            '355.02 Perang Militer, Peperangan',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '355' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Administrasi Negara dan Ilmu Kemiliteran"},{"type":"note","text":"Karya komprehensif tentang perang dan perang total masuk ke kelas ini."},{"type":"note","text":"Begitu juga karya komprehensif tentang strategi perang militer."},{"type":"exclusion_note","text":"Jangan digunakan untuk perang nuklir; kelaskan di 355.0217."},{"type":"exclusion_note","text":"Jangan digunakan untuk perang revolusi, perang saudara, perang gerilya; kelaskan di 355.0218."},{"type":"exclusion_note","text":"Jangan digunakan untuk perang urat saraf; kelaskan di 355.3434."},{"type":"exclusion_note","text":"Jangan digunakan untuk taktik militer; kelaskan di 355.42."},{"type":"exclusion_note","text":"Jangan digunakan untuk taktik perang gerilya; kelaskan di 355.425."},{"type":"exclusion_note","text":"Jangan digunakan untuk simulasi perang; kelaskan di 355.48."},{"type":"exclusion_note","text":"Jangan digunakan untuk strategi perang bintang; kelaskan di 358.174."},{"type":"exclusion_note","text":"Jangan digunakan untuk sejarah perang secara spesifik dan perang di lokasi tertentu; kelaskan di 940 - 999."}]'::jsonb,
            '[{"file":"Kelas 350-359.pdf","page":19,"raw_title":"355.02 Perang Militer, Peperangan"}]'::jsonb,
            19,
            'Karya komprehensif tentang perang dan perang total masuk ke kelas ini.
Begitu juga karya komprehensif tentang strategi perang militer.
Jangan digunakan untuk perang nuklir; kelaskan di 355.0217.
Jangan digunakan untuk perang revolusi, perang saudara, perang gerilya; kelaskan di 355.0218.
Jangan digunakan untuk perang urat saraf; kelaskan di 355.3434.
Jangan digunakan untuk taktik militer; kelaskan di 355.42.
Jangan digunakan untuk taktik perang gerilya; kelaskan di 355.425.
Jangan digunakan untuk simulasi perang; kelaskan di 355.48.
Jangan digunakan untuk strategi perang bintang; kelaskan di 358.174.
Jangan digunakan untuk sejarah perang secara spesifik dan perang di lokasi tertentu; kelaskan di 940 - 999.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '355.2'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '355.2',
            'Sumber Daya Militer, Sumber Daya Kemiliteran',
            NULL,
            '355.2 Sumber Daya Militer, Sumber Daya Kemiliteran',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '355' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Administrasi Negara dan Ilmu Kemiliteran"}]'::jsonb,
            '[{"file":"Kelas 350-359.pdf","page":23,"raw_title":"355.2 Sumber Daya Militer, Sumber Daya Kemiliteran"}]'::jsonb,
            23,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '355.003'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '355.003',
            'Kamus Ilmu Kemiliteran, Ensiklopedia Ilmu Kemiliteran, Konkordans Ilmu Kemiliteran',
            NULL,
            '355.003 Kamus Ilmu Kemiliteran, Ensiklopedia Ilmu Kemiliteran, Konkordans Ilmu Kemiliteran',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '355' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Administrasi Negara dan Ilmu Kemiliteran"}]'::jsonb,
            '[{"file":"Kelas 350-359.pdf","page":18,"raw_title":"355.003 Kamus Ilmu Kemiliteran, Ensiklopedia Ilmu Kemiliteran, Konkordans Ilmu Kemiliteran"}]'::jsonb,
            18,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '355.03'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '355.03',
            'Situasi dan Pertahanan Militer, Situasi dan Pertahanan Kemiliteran',
            NULL,
            '355.03 Situasi dan Pertahanan Militer, Situasi dan Pertahanan Kemiliteran',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '355' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Administrasi Negara dan Ilmu Kemiliteran"}]'::jsonb,
            '[{"file":"Kelas 350-359.pdf","page":20,"raw_title":"355.03 Situasi dan Pertahanan Militer, Situasi dan Pertahanan Kemiliteran"}]'::jsonb,
            20,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '355.3'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '355.3',
            'Organisasi dan Personalia Angkatan Bersenjata',
            NULL,
            '355.3 Organisasi dan Personalia Angkatan Bersenjata',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '355' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Administrasi Negara dan Ilmu Kemiliteran"}]'::jsonb,
            '[{"file":"Kelas 350-359.pdf","page":23,"raw_title":"355.3 Organisasi dan Personalia Angkatan Bersenjata"}]'::jsonb,
            23,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '355.4'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '355.4',
            'Operasi Militer',
            NULL,
            '355.4 Operasi Militer',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '355' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Administrasi Negara dan Ilmu Kemiliteran"},{"type":"note","text":"Pasukan penjaga perdamaian, sabotase, operasi serangan, penyerangan dan pertahanan militer masuk ke kelas ini."},{"type":"note","text":"Begitu juga operasi pembersihan ranjau, daerah operasi militer/DOM."},{"type":"exclusion_note","text":"Jangan digunakan untuk misi militer; kelaskan di 355.032."}]'::jsonb,
            '[{"file":"Kelas 350-359.pdf","page":25,"raw_title":"355.4 Operasi Militer"}]'::jsonb,
            25,
            'Pasukan penjaga perdamaian, sabotase, operasi serangan, penyerangan dan pertahanan militer masuk ke kelas ini.
Begitu juga operasi pembersihan ranjau, daerah operasi militer/DOM.
Jangan digunakan untuk misi militer; kelaskan di 355.032.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '355.005'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '355.005',
            'Terbitan Berseri Ilmu Kemiliteran, Terbitan Berkala Ilmu Kemiliteran',
            NULL,
            '355.005 Terbitan Berseri Ilmu Kemiliteran, Terbitan Berkala Ilmu Kemiliteran',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '355' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Administrasi Negara dan Ilmu Kemiliteran"},{"type":"note","text":"Majalah ilmu kemiliteran, jurnal ilmu kemiliteran, buletin ilmu kemiliteran masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 350-359.pdf","page":18,"raw_title":"355.005 Terbitan Berseri Ilmu Kemiliteran, Terbitan Berkala Ilmu Kemiliteran"}]'::jsonb,
            18,
            'Majalah ilmu kemiliteran, jurnal ilmu kemiliteran, buletin ilmu kemiliteran masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '355.5'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '355.5',
            'Latihan Militer, Latihan Kemiliteran',
            NULL,
            '355.5 Latihan Militer, Latihan Kemiliteran',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '355' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Administrasi Negara dan Ilmu Kemiliteran"},{"type":"note","text":"Latihan militer untuk individu pasukan dan unit tempur masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 350-359.pdf","page":27,"raw_title":"355.5 Latihan Militer, Latihan Kemiliteran"}]'::jsonb,
            27,
            'Latihan militer untuk individu pasukan dan unit tempur masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '355.6'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '355.6',
            'Administrasi Militer, Administrasi Kemiliteran',
            NULL,
            '355.6 Administrasi Militer, Administrasi Kemiliteran',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '355' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Administrasi Negara dan Ilmu Kemiliteran"},{"type":"note","text":"Manajemen militer, manajemen kemiliteran masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 350-359.pdf","page":27,"raw_title":"355.6 Administrasi Militer, Administrasi Kemiliteran"}]'::jsonb,
            27,
            'Manajemen militer, manajemen kemiliteran masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '355.07'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '355.07',
            'Riset Militer, Penelitian Militer, Riset Kemiliteran, Penelitian Kemiliteran',
            NULL,
            '355.07 Riset Militer, Penelitian Militer, Riset Kemiliteran, Penelitian Kemiliteran',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '355' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Administrasi Negara dan Ilmu Kemiliteran"},{"type":"note","text":"Penelitian dan perkembangan kemiliteran masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 350-359.pdf","page":22,"raw_title":"355.07 Riset Militer, Penelitian Militer, Riset Kemiliteran, Penelitian Kemiliteran"}]'::jsonb,
            22,
            'Penelitian dan perkembangan kemiliteran masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '355.7'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '355.7',
            'Instalasi Militer',
            NULL,
            '355.7 Instalasi Militer',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '355' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Administrasi Negara dan Ilmu Kemiliteran"},{"type":"note","text":"Markas militer, ksatrian/kesatrian, kamp militer, pos militer, benteng militer, basis militer masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 350-359.pdf","page":28,"raw_title":"355.7 Instalasi Militer"}]'::jsonb,
            28,
            'Markas militer, ksatrian/kesatrian, kamp militer, pos militer, benteng militer, basis militer masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '355.8'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '355.8',
            'Administrasi Peralatan Militer dan Persenjataan Militer',
            NULL,
            '355.8 Administrasi Peralatan Militer dan Persenjataan Militer',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '355' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Administrasi Negara dan Ilmu Kemiliteran"},{"type":"note","text":"Senjata militer, makanan militer masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 350-359.pdf","page":28,"raw_title":"355.8 Administrasi Peralatan Militer dan Persenjataan Militer"}]'::jsonb,
            28,
            'Senjata militer, makanan militer masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '355.009'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '355.009',
            'Sejarah Militer, Sejarah Kemiliteran, Lokasi Geografis Tertentu Militer, Lokasi Geografis Tertentu Kemiliteran',
            NULL,
            '355.009 Sejarah Militer, Sejarah Kemiliteran, Lokasi Geografis Tertentu Militer, Lokasi Geografis Tertentu Kemiliteran',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '355' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Administrasi Negara dan Ilmu Kemiliteran"},{"type":"note","text":"Tambahkan notasi dari Tabel 2 atau Tabel 2 Perluasan Wilayah Indonesia apabila diperlukan."},{"type":"example","text":"Contoh: militer di Indonesia 355.009598, sejarah kemiliteran di indonesia 355.009598."},{"type":"exclusion_note","text":"Jangan digunakan untuk karya komprehensif tentang perang; kelaskan di 355.02."},{"type":"exclusion_note","text":"Jangan digunakan untuk sejarah perang secara spesifik dan perang di lokasi tertentu; kelaskan di 940 - 999."}]'::jsonb,
            '[{"file":"Kelas 350-359.pdf","page":19,"raw_title":"355.009 Sejarah Militer, Sejarah Kemiliteran, Lokasi Geografis Tertentu Militer, Lokasi Geografis Tertentu Kemiliteran"}]'::jsonb,
            19,
            'Tambahkan notasi dari Tabel 2 atau Tabel 2 Perluasan Wilayah Indonesia apabila diperlukan.
Contoh: militer di Indonesia 355.009598, sejarah kemiliteran di indonesia 355.009598.
Jangan digunakan untuk karya komprehensif tentang perang; kelaskan di 355.02.
Jangan digunakan untuk sejarah perang secara spesifik dan perang di lokasi tertentu; kelaskan di 940 - 999.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '355.0025'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '355.0025',
            'Direktori Ilmu Kemiliteran',
            NULL,
            '355.0025 Direktori Ilmu Kemiliteran',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '355' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Administrasi Negara dan Ilmu Kemiliteran"}]'::jsonb,
            '[{"file":"Kelas 350-359.pdf","page":18,"raw_title":"355.0025 Direktori Ilmu Kemiliteran"}]'::jsonb,
            18,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '355.0071'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '355.0071',
            'Pendidikan Militer, Sekolah Militer, Akademi Militer',
            NULL,
            '355.0071 Pendidikan Militer, Sekolah Militer, Akademi Militer',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '355' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Administrasi Negara dan Ilmu Kemiliteran"}]'::jsonb,
            '[{"file":"Kelas 350-359.pdf","page":18,"raw_title":"355.0071 Pendidikan Militer, Sekolah Militer, Akademi Militer"}]'::jsonb,
            18,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '355.0323 - 355.0329'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '355.0323 - 355.0329',
            'Misi Kemiliteran di Lokasi Tertentu',
            NULL,
            '355.0323 - 355.0329 Misi Kemiliteran di Lokasi Tertentu',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '355' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'number_range',
            'verified',
            'pending',
            TRUE,
            FALSE,
            '[{"type":"group_header","text":"Administrasi Negara dan Ilmu Kemiliteran"},{"type":"note","text":"Tambahkan pada nomor dasar 355.032 notasi 3 - 9 dari Tabel 2 ."},{"type":"example","text":"Contoh: misi kemiliteran ke Vietnam 355.032597."}]'::jsonb,
            '[{"file":"Kelas 350-359.pdf","page":20,"raw_title":"355.0323 - 355.0329 Misi Kemiliteran di Lokasi Tertentu"}]'::jsonb,
            20,
            'Tambahkan pada nomor dasar 355.032 notasi 3 - 9 dari Tabel 2 .
Contoh: misi kemiliteran ke Vietnam 355.032597.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '355.471 - 355.479'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '355.471 - 355.479',
            'Geografi Militer di Lokasi Tertentu',
            NULL,
            '355.471 - 355.479 Geografi Militer di Lokasi Tertentu',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '355' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'number_range',
            'verified',
            'pending',
            TRUE,
            FALSE,
            '[{"type":"group_header","text":"Administrasi Negara dan Ilmu Kemiliteran"},{"type":"note","text":"Operasi militer di lokasi tertentu masuk ke kelas ini."},{"type":"note","text":"Tambahkan pada nomor dasar 355.47 notasi 1 - 9 dari Tabel 2 ."},{"type":"example","text":"Contoh: geografi militer Rusia 355.4747, operasi militer di Rusia 355.4747."}]'::jsonb,
            '[{"file":"Kelas 350-359.pdf","page":26,"raw_title":"355.471 - 355.479 Geografi Militer di Lokasi Tertentu"}]'::jsonb,
            26,
            'Operasi militer di lokasi tertentu masuk ke kelas ini.
Tambahkan pada nomor dasar 355.47 notasi 1 - 9 dari Tabel 2 .
Contoh: geografi militer Rusia 355.4747, operasi militer di Rusia 355.4747.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '355.03303 - 355.03309'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '355.03303 - 355.03309',
            'Situasi dan Pertahanan Kemiliteran di Negara Tertentu',
            NULL,
            '355.03303 - 355.03309 Situasi dan Pertahanan Kemiliteran di Negara Tertentu',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '355' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'number_range',
            'verified',
            'pending',
            TRUE,
            FALSE,
            '[{"type":"group_header","text":"Administrasi Negara dan Ilmu Kemiliteran"},{"type":"note","text":"Tambahkan pada nomor dasar 355.0330 notasi 3 - 9 dari Tabel 2 ."},{"type":"example","text":"Contoh: situasi dan pertahanan militer di Brazil 355.033081."}]'::jsonb,
            '[{"file":"Kelas 350-359.pdf","page":21,"raw_title":"355.03303 - 355.03309 Situasi dan Pertahanan Kemiliteran di Negara Tertentu"}]'::jsonb,
            21,
            'Tambahkan pada nomor dasar 355.0330 notasi 3 - 9 dari Tabel 2 .
Contoh: situasi dan pertahanan militer di Brazil 355.033081.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '355.03321 - 355.03329'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '355.03321 - 355.03329',
            'Kemampuan Militer di Lokasi Tertentu',
            NULL,
            '355.03321 - 355.03329 Kemampuan Militer di Lokasi Tertentu',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '355' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'number_range',
            'verified',
            'pending',
            TRUE,
            FALSE,
            '[{"type":"group_header","text":"Administrasi Negara dan Ilmu Kemiliteran"},{"type":"note","text":"Tambahkan pada nomor dasar 355.0332 notasi 1 - 9 dari Tabel 2 ."},{"type":"example","text":"Contoh: kemampuan militer Swedia 355.0332485, kemampuan militer Amerika Serikat 355.033273."}]'::jsonb,
            '[{"file":"Kelas 350-359.pdf","page":21,"raw_title":"355.03321 - 355.03329 Kemampuan Militer di Lokasi Tertentu"}]'::jsonb,
            21,
            'Tambahkan pada nomor dasar 355.0332 notasi 1 - 9 dari Tabel 2 .
Contoh: kemampuan militer Swedia 355.0332485, kemampuan militer Amerika Serikat 355.033273.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '355.03351 - 355.03359'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '355.03351 - 355.03359',
            'Kebijakan Militer di Negara Tertentu',
            NULL,
            '355.03351 - 355.03359 Kebijakan Militer di Negara Tertentu',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '355' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'number_range',
            'verified',
            'pending',
            TRUE,
            FALSE,
            '[{"type":"group_header","text":"Administrasi Negara dan Ilmu Kemiliteran"},{"type":"note","text":"Tambahkan pada nomor dasar 355.0335 notasi 1 - 9 dari Tabel 2 ."},{"type":"example","text":"Contoh: kebijakan militer Italia 355.033545, kebijakan militer Rusia 355.0335471."}]'::jsonb,
            '[{"file":"Kelas 350-359.pdf","page":21,"raw_title":"355.03351 - 355.03359 Kebijakan Militer di Negara Tertentu"}]'::jsonb,
            21,
            'Tambahkan pada nomor dasar 355.0335 notasi 1 - 9 dari Tabel 2 .
Contoh: kebijakan militer Italia 355.033545, kebijakan militer Rusia 355.0335471.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '355.5093 - 355.5099'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '355.5093 - 355.5099',
            'Pendidikan dan Latihan Kemiliteran di Negara Tertentu',
            NULL,
            '355.5093 - 355.5099 Pendidikan dan Latihan Kemiliteran di Negara Tertentu',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '355' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'number_range',
            'verified',
            'pending',
            TRUE,
            FALSE,
            '[{"type":"group_header","text":"Administrasi Negara dan Ilmu Kemiliteran"},{"type":"note","text":"Tambahkan pada nomor dasar 355.509 notasi 3 - 9 dari Tabel 2 ."},{"type":"example","text":"Contoh: diklat militer di Swiss 355.509494, diklat militer di Mesir 355.50962."}]'::jsonb,
            '[{"file":"Kelas 350-359.pdf","page":27,"raw_title":"355.5093 - 355.5099 Pendidikan dan Latihan Kemiliteran di Negara Tertentu"}]'::jsonb,
            27,
            'Tambahkan pada nomor dasar 355.509 notasi 3 - 9 dari Tabel 2 .
Contoh: diklat militer di Swiss 355.509494, diklat militer di Mesir 355.50962.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '355.007113 - 355.007119'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '355.007113 - 355.007119',
            'Pendidikan Militer di Lokasi Tertentu',
            NULL,
            '355.007113 - 355.007119 Pendidikan Militer di Lokasi Tertentu',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '355' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'number_range',
            'verified',
            'pending',
            TRUE,
            FALSE,
            '[{"type":"group_header","text":"Administrasi Negara dan Ilmu Kemiliteran"},{"type":"note","text":"Tambahkan pada nomor dasar 355.00711 notasi 3 - 9 dari Tabel 2 ."},{"type":"example","text":"Contoh: Akademi Militer Kerajaan di Inggris 355.0071141."}]'::jsonb,
            '[{"file":"Kelas 350-359.pdf","page":18,"raw_title":"355.007113 - 355.007119 Pendidikan Militer di Lokasi Tertentu"}]'::jsonb,
            18,
            'Tambahkan pada nomor dasar 355.00711 notasi 3 - 9 dari Tabel 2 .
Contoh: Akademi Militer Kerajaan di Inggris 355.0071141.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '355.033001 - 355.033005'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '355.033001 - 355.033005',
            'Periode Sejarah Kemiliteran',
            NULL,
            '355.033001 - 355.033005 Periode Sejarah Kemiliteran',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '355' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'number_range',
            'verified',
            'pending',
            TRUE,
            FALSE,
            '[{"type":"group_header","text":"Administrasi Negara dan Ilmu Kemiliteran"},{"type":"note","text":"Tambahkan pada nomor dasar 355.03300 dengan mengikuti angka 090 notasi 0901 - 0905 dari Tabel 1 ."},{"type":"example","text":"Contoh: situasi kemiliteran pada Abad ke-20 355.033004 (bukan 355.033000904)."}]'::jsonb,
            '[{"file":"Kelas 350-359.pdf","page":21,"raw_title":"355.033001 - 355.033005 Periode Sejarah Kemiliteran"}]'::jsonb,
            21,
            'Tambahkan pada nomor dasar 355.03300 dengan mengikuti angka 090 notasi 0901 - 0905 dari Tabel 1 .
Contoh: situasi kemiliteran pada Abad ke-20 355.033004 (bukan 355.033000904).'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '356.1'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '356.1',
            'Infanteri',
            NULL,
            '356.1 Infanteri',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '356' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Administrasi Negara dan Ilmu Kemiliteran"},{"type":"note","text":"Pasukan terjun payung dan komando masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 350-359.pdf","page":28,"raw_title":"356.1 Infanteri"}]'::jsonb,
            28,
            'Pasukan terjun payung dan komando masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '356.09598'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '356.09598',
            'Angkatan Bersenjata Indonesia',
            NULL,
            '356.09598 Angkatan Bersenjata Indonesia',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '356' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Administrasi Negara dan Ilmu Kemiliteran"},{"type":"note","text":"Tentara Republik Indonesia/TNI (dahulu Angkatan Bersenjata Republik Indonesia/ABRI) masuk ke kelas ini."},{"type":"note","text":"TNI Angkatan Darat/TNI AD masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 350-359.pdf","page":28,"raw_title":"356.09598 Angkatan Bersenjata Indonesia"}]'::jsonb,
            28,
            'Tentara Republik Indonesia/TNI (dahulu Angkatan Bersenjata Republik Indonesia/ABRI) masuk ke kelas ini.
TNI Angkatan Darat/TNI AD masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '358.1'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '358.1',
            'Pasukan Peluru Kendali, Kesatuan Peluru Kendali',
            NULL,
            '358.1 Pasukan Peluru Kendali, Kesatuan Peluru Kendali',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '358' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Administrasi Negara dan Ilmu Kemiliteran"}]'::jsonb,
            '[{"file":"Kelas 350-359.pdf","page":29,"raw_title":"358.1 Pasukan Peluru Kendali, Kesatuan Peluru Kendali"}]'::jsonb,
            29,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '358.3'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '358.3',
            'Senjata Pemusnah Massal',
            NULL,
            '358.3 Senjata Pemusnah Massal',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '358' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Administrasi Negara dan Ilmu Kemiliteran"},{"type":"note","text":"Karya interdisipliner tentang senjata pemusnah massal masuk ke kelas ini."},{"type":"note","text":"Angkatan Udara"}]'::jsonb,
            '[{"file":"Kelas 350-359.pdf","page":29,"raw_title":"358.3 Senjata Pemusnah Massal"}]'::jsonb,
            29,
            'Karya interdisipliner tentang senjata pemusnah massal masuk ke kelas ini.
Angkatan Udara'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '358.4'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '358.4',
            'Angkatan Udara',
            NULL,
            '358.4 Angkatan Udara',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '358' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Administrasi Negara dan Ilmu Kemiliteran"},{"type":"note","text":"Pasukan tempur di udara masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 350-359.pdf","page":29,"raw_title":"358.4 Angkatan Udara"}]'::jsonb,
            29,
            'Pasukan tempur di udara masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '358.8'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '358.8',
            'Angkatan Luar Angkasa',
            NULL,
            '358.8 Angkatan Luar Angkasa',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '358' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Administrasi Negara dan Ilmu Kemiliteran"},{"type":"note","text":"Pasukan tempur di luar angkasa masuk ke kelas ini."},{"type":"note","text":"Angkatan Laut"}]'::jsonb,
            '[{"file":"Kelas 350-359.pdf","page":29,"raw_title":"358.8 Angkatan Luar Angkasa"}]'::jsonb,
            29,
            'Pasukan tempur di luar angkasa masuk ke kelas ini.
Angkatan Laut'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '358.24'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '358.24',
            'Kriptografi Militer, Ilmu Membaca Sandi dalam Militer',
            NULL,
            '358.24 Kriptografi Militer, Ilmu Membaca Sandi dalam Militer',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '358' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Administrasi Negara dan Ilmu Kemiliteran"}]'::jsonb,
            '[{"file":"Kelas 350-359.pdf","page":29,"raw_title":"358.24 Kriptografi Militer, Ilmu Membaca Sandi dalam Militer"}]'::jsonb,
            29,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '359.001'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '359.001',
            'Filsafat dan Teori Angkatan Laut',
            NULL,
            '359.001 Filsafat dan Teori Angkatan Laut',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '359' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Administrasi Negara dan Ilmu Kemiliteran"}]'::jsonb,
            '[{"file":"Kelas 350-359.pdf","page":30,"raw_title":"359.001 Filsafat dan Teori Angkatan Laut"}]'::jsonb,
            30,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '359.001 - 359.009'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '359.001 - 359.009',
            'Subdivisi Standar dari Angkatan Laut',
            NULL,
            '359.001 - 359.009 Subdivisi Standar dari Angkatan Laut',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '359' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'number_range',
            'verified',
            'pending',
            TRUE,
            FALSE,
            '[{"type":"group_header","text":"Administrasi Negara dan Ilmu Kemiliteran"}]'::jsonb,
            '[{"file":"Kelas 350-359.pdf","page":30,"raw_title":"359.001 - 359.009 Subdivisi Standar dari Angkatan Laut"}]'::jsonb,
            30,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '359.003'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '359.003',
            'Kamus Angkatan Laut, Ensiklopedia Angkatan Laut, Konkordans Angkatan Laut',
            NULL,
            '359.003 Kamus Angkatan Laut, Ensiklopedia Angkatan Laut, Konkordans Angkatan Laut',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '359' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Administrasi Negara dan Ilmu Kemiliteran"}]'::jsonb,
            '[{"file":"Kelas 350-359.pdf","page":30,"raw_title":"359.003 Kamus Angkatan Laut, Ensiklopedia Angkatan Laut, Konkordans Angkatan Laut"}]'::jsonb,
            30,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '359.03'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '359.03',
            'Pertahanan Angkatan Laut',
            NULL,
            '359.03 Pertahanan Angkatan Laut',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '359' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Administrasi Negara dan Ilmu Kemiliteran"}]'::jsonb,
            '[{"file":"Kelas 350-359.pdf","page":30,"raw_title":"359.03 Pertahanan Angkatan Laut"}]'::jsonb,
            30,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '359.005'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '359.005',
            'Terbitan Berseri Angkatan Laut, Terbitan Berkala Angkatan Laut',
            NULL,
            '359.005 Terbitan Berseri Angkatan Laut, Terbitan Berkala Angkatan Laut',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '359' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Administrasi Negara dan Ilmu Kemiliteran"},{"type":"note","text":"Majalah angkatan laut, jurnal angkatan laut, buletin angkatan laut masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 350-359.pdf","page":30,"raw_title":"359.005 Terbitan Berseri Angkatan Laut, Terbitan Berkala Angkatan Laut"}]'::jsonb,
            30,
            'Majalah angkatan laut, jurnal angkatan laut, buletin angkatan laut masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '359.07'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '359.07',
            'Riset Penelitian dan Pengembangan Angkatan Laut',
            NULL,
            '359.07 Riset Penelitian dan Pengembangan Angkatan Laut',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '359' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Administrasi Negara dan Ilmu Kemiliteran"}]'::jsonb,
            '[{"file":"Kelas 350-359.pdf","page":30,"raw_title":"359.07 Riset Penelitian dan Pengembangan Angkatan Laut"}]'::jsonb,
            30,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '359.9'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '359.9',
            'Angkatan Perang Khusus',
            NULL,
            '359.9 Angkatan Perang Khusus',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '359' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Administrasi Negara dan Ilmu Kemiliteran"},{"type":"note","text":"Pasukan kapal selam perang masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 350-359.pdf","page":30,"raw_title":"359.9 Angkatan Perang Khusus"}]'::jsonb,
            30,
            'Pasukan kapal selam perang masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '359.31'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '359.31',
            'Unit-unit Angkatan Laut',
            NULL,
            '359.31 Unit-unit Angkatan Laut',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '359' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Administrasi Negara dan Ilmu Kemiliteran"},{"type":"note","text":"Skuadron, divisi angkatan laut masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 350-359.pdf","page":30,"raw_title":"359.31 Unit-unit Angkatan Laut"}]'::jsonb,
            30,
            'Skuadron, divisi angkatan laut masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '359.009598'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '359.009598',
            'Angkatan Laut Republik Indonesia',
            NULL,
            '359.009598 Angkatan Laut Republik Indonesia',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '359' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Administrasi Negara dan Ilmu Kemiliteran"},{"type":"note","text":"TNI Angkatan Laut/TNI AL masuk ke kelas ini."},{"type":"note","text":"Kehidupan dan Sumber Daya Angkatan Laut"}]'::jsonb,
            '[{"file":"Kelas 350-359.pdf","page":30,"raw_title":"359.009598 Angkatan Laut Republik Indonesia"}]'::jsonb,
            30,
            'TNI Angkatan Laut/TNI AL masuk ke kelas ini.
Kehidupan dan Sumber Daya Angkatan Laut'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '355.11'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '355.11',
            'Masa Tugas Militer, Masa Dinas Militer, Kepangkatan, Kenaikan Pangkat, Penurunan Pangkat, Masa Purna Tugas',
            NULL,
            '355.11 Masa Tugas Militer, Masa Dinas Militer, Kepangkatan, Kenaikan Pangkat, Penurunan Pangkat, Masa Purna Tugas',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '355.1' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Administrasi Negara dan Ilmu Kemiliteran"},{"type":"note","text":"Kemiliteran"}]'::jsonb,
            '[{"file":"Kelas 350-359.pdf","page":22,"raw_title":"355.11 Masa Tugas Militer, Masa Dinas Militer, Kepangkatan, Kenaikan Pangkat, Penurunan Pangkat, Masa Purna Tugas"}]'::jsonb,
            22,
            'Kemiliteran'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '355.12'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '355.12',
            'Kondisi Kehidupan Militer',
            NULL,
            '355.12 Kondisi Kehidupan Militer',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '355.1' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Administrasi Negara dan Ilmu Kemiliteran"},{"type":"note","text":"Moral militer, motivasi militer masuk ke kelas ini."},{"type":"note","text":"Begitu juga kondisi di zona perang, kondisi di kamp, kondisi di barak."},{"type":"note","text":"Begitu juga karya komprehensif tentang perumahan militer."}]'::jsonb,
            '[{"file":"Kelas 350-359.pdf","page":22,"raw_title":"355.12 Kondisi Kehidupan Militer"}]'::jsonb,
            22,
            'Moral militer, motivasi militer masuk ke kelas ini.
Begitu juga kondisi di zona perang, kondisi di kamp, kondisi di barak.
Begitu juga karya komprehensif tentang perumahan militer.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '355.13'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '355.13',
            'Etika Militer, Etika Kemiliteran',
            NULL,
            '355.13 Etika Militer, Etika Kemiliteran',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '355.1' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Administrasi Negara dan Ilmu Kemiliteran"},{"type":"note","text":"Sumpah prajurit/Sapta Marga masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 350-359.pdf","page":22,"raw_title":"355.13 Etika Militer, Etika Kemiliteran"}]'::jsonb,
            22,
            'Sumpah prajurit/Sapta Marga masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '355.14'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '355.14',
            'Seragam Militer, Seragam Kemiliteran',
            NULL,
            '355.14 Seragam Militer, Seragam Kemiliteran',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '355.1' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Administrasi Negara dan Ilmu Kemiliteran"},{"type":"note","text":"Karya komprehensif tentang seragam militer masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 350-359.pdf","page":22,"raw_title":"355.14 Seragam Militer, Seragam Kemiliteran"}]'::jsonb,
            22,
            'Karya komprehensif tentang seragam militer masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '355.15'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '355.15',
            'Warna dan Standar Kemiliteran',
            NULL,
            '355.15 Warna dan Standar Kemiliteran',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '355.1' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Administrasi Negara dan Ilmu Kemiliteran"}]'::jsonb,
            '[{"file":"Kelas 350-359.pdf","page":22,"raw_title":"355.15 Warna dan Standar Kemiliteran"}]'::jsonb,
            22,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '355.16'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '355.16',
            'Perayaan Kemiliteran, Peringatan Kemiliteran',
            NULL,
            '355.16 Perayaan Kemiliteran, Peringatan Kemiliteran',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '355.1' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Administrasi Negara dan Ilmu Kemiliteran"}]'::jsonb,
            '[{"file":"Kelas 350-359.pdf","page":23,"raw_title":"355.16 Perayaan Kemiliteran, Peringatan Kemiliteran"}]'::jsonb,
            23,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '355.17'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '355.17',
            'Upacara Militer, Upacara Kemiliteran',
            NULL,
            '355.17 Upacara Militer, Upacara Kemiliteran',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '355.1' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Administrasi Negara dan Ilmu Kemiliteran"}]'::jsonb,
            '[{"file":"Kelas 350-359.pdf","page":23,"raw_title":"355.17 Upacara Militer, Upacara Kemiliteran"}]'::jsonb,
            23,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '355.22'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '355.22',
            'Sumber Daya Manusia untuk Kemiliteran',
            NULL,
            '355.22 Sumber Daya Manusia untuk Kemiliteran',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '355.2' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Administrasi Negara dan Ilmu Kemiliteran"}]'::jsonb,
            '[{"file":"Kelas 350-359.pdf","page":23,"raw_title":"355.22 Sumber Daya Manusia untuk Kemiliteran"}]'::jsonb,
            23,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '355.24'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '355.24',
            'Sumber Daya Militer Selain Manusia',
            NULL,
            '355.24 Sumber Daya Militer Selain Manusia',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '355.2' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Administrasi Negara dan Ilmu Kemiliteran"}]'::jsonb,
            '[{"file":"Kelas 350-359.pdf","page":23,"raw_title":"355.24 Sumber Daya Militer Selain Manusia"}]'::jsonb,
            23,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '355.26'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '355.26',
            'Industri Militer',
            NULL,
            '355.26 Industri Militer',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '355.2' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Administrasi Negara dan Ilmu Kemiliteran"}]'::jsonb,
            '[{"file":"Kelas 350-359.pdf","page":23,"raw_title":"355.26 Industri Militer"}]'::jsonb,
            23,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '355.027'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '355.027',
            'Sebab Perang, Akibat Perang, Penyebab Peperangan',
            NULL,
            '355.027 Sebab Perang, Akibat Perang, Penyebab Peperangan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '355.02' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Administrasi Negara dan Ilmu Kemiliteran"}]'::jsonb,
            '[{"file":"Kelas 350-359.pdf","page":20,"raw_title":"355.027 Sebab Perang, Akibat Perang, Penyebab Peperangan"}]'::jsonb,
            20,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '355.27'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '355.27',
            'Fasilitas Transportasi Militer dan Komunikasi Militer',
            NULL,
            '355.27 Fasilitas Transportasi Militer dan Komunikasi Militer',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '355.2' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Administrasi Negara dan Ilmu Kemiliteran"}]'::jsonb,
            '[{"file":"Kelas 350-359.pdf","page":23,"raw_title":"355.27 Fasilitas Transportasi Militer dan Komunikasi Militer"}]'::jsonb,
            23,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '355.28'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '355.28',
            'Mobilisasi Militer',
            NULL,
            '355.28 Mobilisasi Militer',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '355.2' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Administrasi Negara dan Ilmu Kemiliteran"},{"type":"note","text":"Mobilisasi umum masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 350-359.pdf","page":23,"raw_title":"355.28 Mobilisasi Militer"}]'::jsonb,
            23,
            'Mobilisasi umum masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '355.29'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '355.29',
            'Demobilisasi Militer',
            NULL,
            '355.29 Demobilisasi Militer',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '355.2' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Administrasi Negara dan Ilmu Kemiliteran"}]'::jsonb,
            '[{"file":"Kelas 350-359.pdf","page":23,"raw_title":"355.29 Demobilisasi Militer"}]'::jsonb,
            23,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '355.031'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '355.031',
            'Hubungan Militer, Kerjasama Militer',
            NULL,
            '355.031 Hubungan Militer, Kerjasama Militer',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '355.03' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Administrasi Negara dan Ilmu Kemiliteran"},{"type":"note","text":"Aliansi militer, pakta militer masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 350-359.pdf","page":20,"raw_title":"355.031 Hubungan Militer, Kerjasama Militer"}]'::jsonb,
            20,
            'Aliansi militer, pakta militer masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '355.31'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '355.31',
            'Jenis Unit Militer',
            NULL,
            '355.31 Jenis Unit Militer',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '355.3' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Administrasi Negara dan Ilmu Kemiliteran"},{"type":"note","text":"Satuan tempur masuk ke kelas ini."},{"type":"note","text":"Begitu juga pasukan tempur."}]'::jsonb,
            '[{"file":"Kelas 350-359.pdf","page":24,"raw_title":"355.31 Jenis Unit Militer"}]'::jsonb,
            24,
            'Satuan tempur masuk ke kelas ini.
Begitu juga pasukan tempur.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '355.032'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '355.032',
            'Misi Militer, Misi Kemiliteran',
            NULL,
            '355.032 Misi Militer, Misi Kemiliteran',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '355.03' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Administrasi Negara dan Ilmu Kemiliteran"},{"type":"exclusion_note","text":"Jangan digunakan untuk operasi militer; kelaskan di 355.4."}]'::jsonb,
            '[{"file":"Kelas 350-359.pdf","page":20,"raw_title":"355.032 Misi Militer, Misi Kemiliteran"}]'::jsonb,
            20,
            'Jangan digunakan untuk operasi militer; kelaskan di 355.4.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '355.33'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '355.33',
            'Heirarkis Militer',
            NULL,
            '355.33 Heirarkis Militer',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '355.3' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Administrasi Negara dan Ilmu Kemiliteran"}]'::jsonb,
            '[{"file":"Kelas 350-359.pdf","page":24,"raw_title":"355.33 Heirarkis Militer"}]'::jsonb,
            24,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '355.34'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '355.34',
            'Layanan Non Satuan Tempur',
            NULL,
            '355.34 Layanan Non Satuan Tempur',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '355.3' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Administrasi Negara dan Ilmu Kemiliteran"},{"type":"note","text":"Karya interdisipliner tentang layanan sosial dari militer masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 350-359.pdf","page":24,"raw_title":"355.34 Layanan Non Satuan Tempur"}]'::jsonb,
            24,
            'Karya interdisipliner tentang layanan sosial dari militer masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '355.35'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '355.35',
            'Unit Tempur Berdasarkan Bidang Layanan',
            NULL,
            '355.35 Unit Tempur Berdasarkan Bidang Layanan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '355.3' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Administrasi Negara dan Ilmu Kemiliteran"}]'::jsonb,
            '[{"file":"Kelas 350-359.pdf","page":24,"raw_title":"355.35 Unit Tempur Berdasarkan Bidang Layanan"}]'::jsonb,
            24,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '355.37'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '355.37',
            'Tentara Cadangan',
            NULL,
            '355.37 Tentara Cadangan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '355.3' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Administrasi Negara dan Ilmu Kemiliteran"},{"type":"note","text":"Milisi bersenjata, garda nasional masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 350-359.pdf","page":25,"raw_title":"355.37 Tentara Cadangan"}]'::jsonb,
            25,
            'Milisi bersenjata, garda nasional masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '355.41'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '355.41',
            'Operasi Bantuan Militer',
            NULL,
            '355.41 Operasi Bantuan Militer',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '355.4' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Administrasi Negara dan Ilmu Kemiliteran"},{"type":"note","text":"Kamuflase militer, pengintaian militer, pergerakan pasukan masuk ke kelas ini."},{"type":"note","text":"Begitu juga pembebasan dan penanganan tawanan perang."}]'::jsonb,
            '[{"file":"Kelas 350-359.pdf","page":25,"raw_title":"355.41 Operasi Bantuan Militer"}]'::jsonb,
            25,
            'Kamuflase militer, pengintaian militer, pergerakan pasukan masuk ke kelas ini.
Begitu juga pembebasan dan penanganan tawanan perang.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '355.42'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '355.42',
            'Taktik Militer',
            NULL,
            '355.42 Taktik Militer',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '355.4' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Administrasi Negara dan Ilmu Kemiliteran"}]'::jsonb,
            '[{"file":"Kelas 350-359.pdf","page":26,"raw_title":"355.42 Taktik Militer"}]'::jsonb,
            26,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '355.44'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '355.44',
            'Blokade Militer',
            NULL,
            '355.44 Blokade Militer',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '355.4' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Administrasi Negara dan Ilmu Kemiliteran"}]'::jsonb,
            '[{"file":"Kelas 350-359.pdf","page":26,"raw_title":"355.44 Blokade Militer"}]'::jsonb,
            26,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '355.47'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '355.47',
            'Geografi Militer',
            NULL,
            '355.47 Geografi Militer',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '355.4' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Administrasi Negara dan Ilmu Kemiliteran"}]'::jsonb,
            '[{"file":"Kelas 350-359.pdf","page":26,"raw_title":"355.47 Geografi Militer"}]'::jsonb,
            26,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '355.48'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '355.48',
            'Simulasi Perang',
            NULL,
            '355.48 Simulasi Perang',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '355.4' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Administrasi Negara dan Ilmu Kemiliteran"},{"type":"note","text":"Analisis teknik peperangan masuk ke kelas ini."},{"type":"exclusion_note","text":"Jangan digunakan untuk latihan militer; kelaskan di 355.5."}]'::jsonb,
            '[{"file":"Kelas 350-359.pdf","page":26,"raw_title":"355.48 Simulasi Perang"}]'::jsonb,
            26,
            'Analisis teknik peperangan masuk ke kelas ini.
Jangan digunakan untuk latihan militer; kelaskan di 355.5.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '355.49'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '355.49',
            'Pemerintahan Militer',
            NULL,
            '355.49 Pemerintahan Militer',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '355.4' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Administrasi Negara dan Ilmu Kemiliteran"}]'::jsonb,
            '[{"file":"Kelas 350-359.pdf","page":27,"raw_title":"355.49 Pemerintahan Militer"}]'::jsonb,
            27,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '355.52'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '355.52',
            'Manuver Militer',
            NULL,
            '355.52 Manuver Militer',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '355.5' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Administrasi Negara dan Ilmu Kemiliteran"}]'::jsonb,
            '[{"file":"Kelas 350-359.pdf","page":27,"raw_title":"355.52 Manuver Militer"}]'::jsonb,
            27,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '355.61'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '355.61',
            'Manajemen Personalia Militer, Manajemen Personalia Kemiliteran',
            NULL,
            '355.61 Manajemen Personalia Militer, Manajemen Personalia Kemiliteran',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '355.6' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Administrasi Negara dan Ilmu Kemiliteran"},{"type":"note","text":"Job deskripsi militer masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 350-359.pdf","page":27,"raw_title":"355.61 Manajemen Personalia Militer, Manajemen Personalia Kemiliteran"}]'::jsonb,
            27,
            'Job deskripsi militer masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '355.62'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '355.62',
            'Administrasi Persediaan dan Keuangan Militer',
            NULL,
            '355.62 Administrasi Persediaan dan Keuangan Militer',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '355.6' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Administrasi Negara dan Ilmu Kemiliteran"},{"type":"note","text":"Kontrak militer, barang inventaris militer masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 350-359.pdf","page":27,"raw_title":"355.62 Administrasi Persediaan dan Keuangan Militer"}]'::jsonb,
            27,
            'Kontrak militer, barang inventaris militer masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '355.63'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '355.63',
            'Administrasi Penggajian Militer',
            NULL,
            '355.63 Administrasi Penggajian Militer',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '355.6' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Administrasi Negara dan Ilmu Kemiliteran"},{"type":"note","text":"Gaji tentara, tunjangan tentara, kesejahteraan tentara masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 350-359.pdf","page":27,"raw_title":"355.63 Administrasi Penggajian Militer"}]'::jsonb,
            27,
            'Gaji tentara, tunjangan tentara, kesejahteraan tentara masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '355.69'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '355.69',
            'Persuratan Militer, Layanan Pemakaman Militer',
            NULL,
            '355.69 Persuratan Militer, Layanan Pemakaman Militer',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '355.6' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Administrasi Negara dan Ilmu Kemiliteran"},{"type":"note","text":"Surat-menyurat kemiliteran masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 350-359.pdf","page":28,"raw_title":"355.69 Persuratan Militer, Layanan Pemakaman Militer"}]'::jsonb,
            28,
            'Surat-menyurat kemiliteran masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '355.71'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '355.71',
            'Barak Militer',
            NULL,
            '355.71 Barak Militer',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '355.7' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Administrasi Negara dan Ilmu Kemiliteran"}]'::jsonb,
            '[{"file":"Kelas 350-359.pdf","page":28,"raw_title":"355.71 Barak Militer"}]'::jsonb,
            28,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '355.82'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '355.82',
            'Jenis-Jenis Senjata Militer Tertentu, Ordonans',
            NULL,
            '355.82 Jenis-Jenis Senjata Militer Tertentu, Ordonans',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '355.8' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Administrasi Negara dan Ilmu Kemiliteran"}]'::jsonb,
            '[{"file":"Kelas 350-359.pdf","page":28,"raw_title":"355.82 Jenis-Jenis Senjata Militer Tertentu, Ordonans"}]'::jsonb,
            28,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '355.0092'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '355.0092',
            'Personel Militer',
            NULL,
            '355.0092 Personel Militer',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '355.009' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Administrasi Negara dan Ilmu Kemiliteran"},{"type":"note","text":"Nomor opsional: 923.5 biografi ahli militer."},{"type":"note","text":"Tentara, prajurit, serdadu, provost/polisi militer masuk ke kelas ini."},{"type":"note","text":"Perang Militer"}]'::jsonb,
            '[{"file":"Kelas 350-359.pdf","page":19,"raw_title":"355.0092 Personel Militer"}]'::jsonb,
            19,
            'Nomor opsional: 923.5 biografi ahli militer.
Tentara, prajurit, serdadu, provost/polisi militer masuk ke kelas ini.
Perang Militer'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '355.134'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '355.134',
            'Penghargaan Militer, Penghargaan Kemiliteran',
            NULL,
            '355.134 Penghargaan Militer, Penghargaan Kemiliteran',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '355.13' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Administrasi Negara dan Ilmu Kemiliteran"},{"type":"note","text":"Medali, lencana, dan tanda jasa masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 350-359.pdf","page":22,"raw_title":"355.134 Penghargaan Militer, Penghargaan Kemiliteran"}]'::jsonb,
            22,
            'Medali, lencana, dan tanda jasa masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '355.0213'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '355.0213',
            'Militerisme',
            NULL,
            '355.0213 Militerisme',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '355.02' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Administrasi Negara dan Ilmu Kemiliteran"}]'::jsonb,
            '[{"file":"Kelas 350-359.pdf","page":19,"raw_title":"355.0213 Militerisme"}]'::jsonb,
            19,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '355.0215'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '355.0215',
            'Perang Terbatas',
            NULL,
            '355.0215 Perang Terbatas',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '355.02' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Administrasi Negara dan Ilmu Kemiliteran"}]'::jsonb,
            '[{"file":"Kelas 350-359.pdf","page":19,"raw_title":"355.0215 Perang Terbatas"}]'::jsonb,
            19,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '355.0217'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '355.0217',
            'Perang Nuklir',
            NULL,
            '355.0217 Perang Nuklir',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '355.02' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Administrasi Negara dan Ilmu Kemiliteran"},{"type":"note","text":"Karya komprehensif tentang senjata nuklir masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 350-359.pdf","page":20,"raw_title":"355.0217 Perang Nuklir"}]'::jsonb,
            20,
            'Karya komprehensif tentang senjata nuklir masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '355.0218'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '355.0218',
            'Perang Revolusi',
            NULL,
            '355.0218 Perang Revolusi',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '355.02' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Administrasi Negara dan Ilmu Kemiliteran"},{"type":"note","text":"Perang sipil/perang saudara, perang gerilya masuk ke kelas ini."},{"type":"exclusion_note","text":"Jangan digunakan untuk taktik perang gerilya; kelaskan di 355.425."}]'::jsonb,
            '[{"file":"Kelas 350-359.pdf","page":20,"raw_title":"355.0218 Perang Revolusi"}]'::jsonb,
            20,
            'Perang sipil/perang saudara, perang gerilya masuk ke kelas ini.
Jangan digunakan untuk taktik perang gerilya; kelaskan di 355.425.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '355.223'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '355.223',
            'Rekruitmen Kemiliteran dan Pelatihan Kemiliteran',
            NULL,
            '355.223 Rekruitmen Kemiliteran dan Pelatihan Kemiliteran',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '355.22' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Administrasi Negara dan Ilmu Kemiliteran"},{"type":"note","text":"Rekruitmen tentara masuk ke kelas ini."},{"type":"note","text":"Begitu juga pendaftaran tentara."}]'::jsonb,
            '[{"file":"Kelas 350-359.pdf","page":23,"raw_title":"355.223 Rekruitmen Kemiliteran dan Pelatihan Kemiliteran"}]'::jsonb,
            23,
            'Rekruitmen tentara masuk ke kelas ini.
Begitu juga pendaftaran tentara.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '355.0332'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '355.0332',
            'Kemampuan Militer, Kesiapan Tempur',
            NULL,
            '355.0332 Kemampuan Militer, Kesiapan Tempur',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '355.03' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Administrasi Negara dan Ilmu Kemiliteran"},{"type":"note","text":"Karya komprehensif tentang kemampuan militer dan kesiapan tempur militer masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 350-359.pdf","page":21,"raw_title":"355.0332 Kemampuan Militer, Kesiapan Tempur"}]'::jsonb,
            21,
            'Karya komprehensif tentang kemampuan militer dan kesiapan tempur militer masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '355.0335'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '355.0335',
            'Kebijakan Militer',
            NULL,
            '355.0335 Kebijakan Militer',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '355.03' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Administrasi Negara dan Ilmu Kemiliteran"}]'::jsonb,
            '[{"file":"Kelas 350-359.pdf","page":21,"raw_title":"355.0335 Kebijakan Militer"}]'::jsonb,
            21,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '355.342'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '355.342',
            'Hubungan Kemasyarakatan Militer, Humas Militer',
            NULL,
            '355.342 Hubungan Kemasyarakatan Militer, Humas Militer',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '355.34' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Administrasi Negara dan Ilmu Kemiliteran"}]'::jsonb,
            '[{"file":"Kelas 350-359.pdf","page":24,"raw_title":"355.342 Hubungan Kemasyarakatan Militer, Humas Militer"}]'::jsonb,
            24,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '355.345'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '355.345',
            'Layanan Kesehatan Militer, Layanan Medis Militer',
            NULL,
            '355.345 Layanan Kesehatan Militer, Layanan Medis Militer',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '355.34' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Administrasi Negara dan Ilmu Kemiliteran"},{"type":"note","text":"Rumah sakit militer masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 350-359.pdf","page":24,"raw_title":"355.345 Layanan Kesehatan Militer, Layanan Medis Militer"}]'::jsonb,
            24,
            'Rumah sakit militer masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '355.346'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '355.346',
            'Layanan Rekreasi untuk Militer',
            NULL,
            '355.346 Layanan Rekreasi untuk Militer',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '355.34' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Administrasi Negara dan Ilmu Kemiliteran"}]'::jsonb,
            '[{"file":"Kelas 350-359.pdf","page":24,"raw_title":"355.346 Layanan Rekreasi untuk Militer"}]'::jsonb,
            24,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '355.347'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '355.347',
            'Layanan Keagamaan untuk Militer',
            NULL,
            '355.347 Layanan Keagamaan untuk Militer',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '355.34' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Administrasi Negara dan Ilmu Kemiliteran"}]'::jsonb,
            '[{"file":"Kelas 350-359.pdf","page":24,"raw_title":"355.347 Layanan Keagamaan untuk Militer"}]'::jsonb,
            24,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '355.351'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '355.351',
            'Pasukan Garis Depan, Pasukan Perbatasan',
            NULL,
            '355.351 Pasukan Garis Depan, Pasukan Perbatasan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '355.35' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Administrasi Negara dan Ilmu Kemiliteran"}]'::jsonb,
            '[{"file":"Kelas 350-359.pdf","page":25,"raw_title":"355.351 Pasukan Garis Depan, Pasukan Perbatasan"}]'::jsonb,
            25,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '355.352'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '355.352',
            'Pasukan Ekspedisi',
            NULL,
            '355.352 Pasukan Ekspedisi',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '355.35' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Administrasi Negara dan Ilmu Kemiliteran"}]'::jsonb,
            '[{"file":"Kelas 350-359.pdf","page":25,"raw_title":"355.352 Pasukan Ekspedisi"}]'::jsonb,
            25,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '355.354'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '355.354',
            'Tentara Bayaran, Tentara Sewaan',
            NULL,
            '355.354 Tentara Bayaran, Tentara Sewaan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '355.35' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Administrasi Negara dan Ilmu Kemiliteran"}]'::jsonb,
            '[{"file":"Kelas 350-359.pdf","page":25,"raw_title":"355.354 Tentara Bayaran, Tentara Sewaan"}]'::jsonb,
            25,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '355.356'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '355.356',
            'Tentara Koalisi',
            NULL,
            '355.356 Tentara Koalisi',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '355.35' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Administrasi Negara dan Ilmu Kemiliteran"},{"type":"note","text":"Tentara multinasional masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 350-359.pdf","page":25,"raw_title":"355.356 Tentara Koalisi"}]'::jsonb,
            25,
            'Tentara multinasional masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '355.357'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '355.357',
            'Pasukan Internasional',
            NULL,
            '355.357 Pasukan Internasional',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '355.35' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Administrasi Negara dan Ilmu Kemiliteran"},{"type":"note","text":"Pasukan penjaga perdamaian internasional masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 350-359.pdf","page":25,"raw_title":"355.357 Pasukan Internasional"}]'::jsonb,
            25,
            'Pasukan penjaga perdamaian internasional masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '355.359'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '355.359',
            'Legiun Asing',
            NULL,
            '355.359 Legiun Asing',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '355.35' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Administrasi Negara dan Ilmu Kemiliteran"}]'::jsonb,
            '[{"file":"Kelas 350-359.pdf","page":25,"raw_title":"355.359 Legiun Asing"}]'::jsonb,
            25,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '355.411'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '355.411',
            'Logistik Militer',
            NULL,
            '355.411 Logistik Militer',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '355.41' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Administrasi Negara dan Ilmu Kemiliteran"},{"type":"note","text":"Bantuan logistik militer masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 350-359.pdf","page":25,"raw_title":"355.411 Logistik Militer"}]'::jsonb,
            25,
            'Bantuan logistik militer masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '355.422'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '355.422',
            'Taktik Khusus',
            NULL,
            '355.422 Taktik Khusus',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '355.42' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Administrasi Negara dan Ilmu Kemiliteran"},{"type":"note","text":"Pertahanan anti serangan udara, infiltrasi/penyusupan militer, penyerangan dan serangan balik, pendaratan pasukan masuk ke kelas"},{"type":"note","text":"ini."}]'::jsonb,
            '[{"file":"Kelas 350-359.pdf","page":26,"raw_title":"355.422 Taktik Khusus"}]'::jsonb,
            26,
            'Pertahanan anti serangan udara, infiltrasi/penyusupan militer, penyerangan dan serangan balik, pendaratan pasukan masuk ke kelas
ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '355.425'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '355.425',
            'Taktik Perang Gerilya',
            NULL,
            '355.425 Taktik Perang Gerilya',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '355.42' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Administrasi Negara dan Ilmu Kemiliteran"}]'::jsonb,
            '[{"file":"Kelas 350-359.pdf","page":26,"raw_title":"355.425 Taktik Perang Gerilya"}]'::jsonb,
            26,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '355.821'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '355.821',
            'Senjata Artileri, Senjata Berat',
            NULL,
            '355.821 Senjata Artileri, Senjata Berat',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '355.82' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Administrasi Negara dan Ilmu Kemiliteran"},{"type":"note","text":"Angkatan Perang Tertentu"},{"type":"note","text":"Angkatan Darat"}]'::jsonb,
            '[{"file":"Kelas 350-359.pdf","page":28,"raw_title":"355.821 Senjata Artileri, Senjata Berat"}]'::jsonb,
            28,
            'Angkatan Perang Tertentu
Angkatan Darat'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '355.03109'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '355.03109',
            'Kerjasama Militer Antara Dua Negara',
            NULL,
            '355.03109 Kerjasama Militer Antara Dua Negara',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '355.031' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Administrasi Negara dan Ilmu Kemiliteran"},{"type":"note","text":"Tambahkan pada nomor dasar 355.03109 notasi 3 - 9 dari Tabel 2 ."},{"type":"example","text":"Contoh: kerjasama militer antara Cina dan Myanmar 355.031095109591."},{"type":"note","text":"Tambahkan \"0\" apabila melibatkan dua negara."},{"type":"example","text":"Contoh: kerjasama militer antara Indonesia dan Malaysia 355.03109598095951."}]'::jsonb,
            '[{"file":"Kelas 350-359.pdf","page":20,"raw_title":"355.03109 Kerjasama Militer Antara Dua Negara"}]'::jsonb,
            20,
            'Tambahkan pada nomor dasar 355.03109 notasi 3 - 9 dari Tabel 2 .
Contoh: kerjasama militer antara Cina dan Myanmar 355.031095109591.
Tambahkan "0" apabila melibatkan dua negara.
Contoh: kerjasama militer antara Indonesia dan Malaysia 355.03109598095951.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '355.03301'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '355.03301',
            'Kemiliteran di Wilayah Umum',
            NULL,
            '355.03301 Kemiliteran di Wilayah Umum',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '355.03' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Administrasi Negara dan Ilmu Kemiliteran"},{"type":"note","text":"Tambahkan pada nomor dasar 355.03301 dengan mengikuti angka 1 notasi 11 - 19 dari Tabel 2 ."},{"type":"example","text":"Contoh: situasi kemiliteran di negara-negara berkembang 355.03301724 (bukan 355.033011724)."}]'::jsonb,
            '[{"file":"Kelas 350-359.pdf","page":21,"raw_title":"355.03301 Kemiliteran di Wilayah Umum"}]'::jsonb,
            21,
            'Tambahkan pada nomor dasar 355.03301 dengan mengikuti angka 1 notasi 11 - 19 dari Tabel 2 .
Contoh: situasi kemiliteran di negara-negara berkembang 355.03301724 (bukan 355.033011724).'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '355.3432'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '355.3432',
            'Intelejen Militer, Spionase Militer',
            NULL,
            '355.3432 Intelejen Militer, Spionase Militer',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '355.34' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Administrasi Negara dan Ilmu Kemiliteran"},{"type":"exclusion_note","text":"Jangan digunakan untuk karya interdisipliner tentang spionase; kelaskan di 327.12."}]'::jsonb,
            '[{"file":"Kelas 350-359.pdf","page":24,"raw_title":"355.3432 Intelejen Militer, Spionase Militer"}]'::jsonb,
            24,
            'Jangan digunakan untuk karya interdisipliner tentang spionase; kelaskan di 327.12.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '355.3433'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '355.3433',
            'Kontraintelejen Militer',
            NULL,
            '355.3433 Kontraintelejen Militer',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '355.34' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Administrasi Negara dan Ilmu Kemiliteran"}]'::jsonb,
            '[{"file":"Kelas 350-359.pdf","page":24,"raw_title":"355.3433 Kontraintelejen Militer"}]'::jsonb,
            24,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '355.3434'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '355.3434',
            'Psikologi Militer, Psikologi Kemiliteran',
            NULL,
            '355.3434 Psikologi Militer, Psikologi Kemiliteran',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '355.34' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Administrasi Negara dan Ilmu Kemiliteran"},{"type":"note","text":"Perang psikologis, perang urat saraf masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 350-359.pdf","page":24,"raw_title":"355.3434 Psikologi Militer, Psikologi Kemiliteran"}]'::jsonb,
            24,
            'Perang psikologis, perang urat saraf masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '355.5071'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '355.5071',
            'Pendidikan dan Latihan Kemiliteran',
            NULL,
            '355.5071 Pendidikan dan Latihan Kemiliteran',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '355.5' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Administrasi Negara dan Ilmu Kemiliteran"},{"type":"note","text":"Pusat pendidikan dan latihan militer/pusdiklat militer masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 350-359.pdf","page":27,"raw_title":"355.5071 Pendidikan dan Latihan Kemiliteran"}]'::jsonb,
            27,
            'Pusat pendidikan dan latihan militer/pusdiklat militer masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '355.22362'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '355.22362',
            'Tentara Sukarela, Sukarelawan Militer',
            NULL,
            '355.22362 Tentara Sukarela, Sukarelawan Militer',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '355.223' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Administrasi Negara dan Ilmu Kemiliteran"}]'::jsonb,
            '[{"file":"Kelas 350-359.pdf","page":23,"raw_title":"355.22362 Tentara Sukarela, Sukarelawan Militer"}]'::jsonb,
            23,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '355.22363'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '355.22363',
            'Wajib Militer',
            NULL,
            '355.22363 Wajib Militer',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '355.223' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Administrasi Negara dan Ilmu Kemiliteran"}]'::jsonb,
            '[{"file":"Kelas 350-359.pdf","page":23,"raw_title":"355.22363 Wajib Militer"}]'::jsonb,
            23,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '355.47598'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '355.47598',
            'Geografi Militer Indonesia',
            NULL,
            '355.47598 Geografi Militer Indonesia',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '355.47' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Administrasi Negara dan Ilmu Kemiliteran"},{"type":"note","text":"Operasi militer di Indonesia masuk ke kelas ini."},{"type":"note","text":"Tambahkan pada nomor dasar 355.47 notasi dari Tabel 2 Perluasan Wilayah Indonesia untuk lokasi yang lebih rinci."},{"type":"example","text":"Contoh: geografi militer di Aceh/operasi militer di Aceh 355.4759811, geografi militer di Papua/operasi militer di Papua 355.475988."}]'::jsonb,
            '[{"file":"Kelas 350-359.pdf","page":26,"raw_title":"355.47598 Geografi Militer Indonesia"}]'::jsonb,
            26,
            'Operasi militer di Indonesia masuk ke kelas ini.
Tambahkan pada nomor dasar 355.47 notasi dari Tabel 2 Perluasan Wilayah Indonesia untuk lokasi yang lebih rinci.
Contoh: geografi militer di Aceh/operasi militer di Aceh 355.4759811, geografi militer di Papua/operasi militer di Papua 355.475988.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '355.0330598'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '355.0330598',
            'Situasi dan Pertahanan Militer Indonesia, Situasi dan Pertahanan Kemiliteran Indonesia',
            NULL,
            '355.0330598 Situasi dan Pertahanan Militer Indonesia, Situasi dan Pertahanan Kemiliteran Indonesia',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '355.03' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Administrasi Negara dan Ilmu Kemiliteran"}]'::jsonb,
            '[{"file":"Kelas 350-359.pdf","page":21,"raw_title":"355.0330598 Situasi dan Pertahanan Militer Indonesia, Situasi dan Pertahanan Kemiliteran Indonesia"}]'::jsonb,
            21,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '355.0332598'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '355.0332598',
            'Kemampuan Militer Indonesia',
            NULL,
            '355.0332598 Kemampuan Militer Indonesia',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '355.0332' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Administrasi Negara dan Ilmu Kemiliteran"},{"type":"note","text":"Kemampuan tempur militer Indonesia, kesiapan tempur militer Indonesia masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 350-359.pdf","page":21,"raw_title":"355.0332598 Kemampuan Militer Indonesia"}]'::jsonb,
            21,
            'Kemampuan tempur militer Indonesia, kesiapan tempur militer Indonesia masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '355.0335598'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '355.0335598',
            'Kebijakan Militer Indonesia',
            NULL,
            '355.0335598 Kebijakan Militer Indonesia',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '355.0335' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Administrasi Negara dan Ilmu Kemiliteran"}]'::jsonb,
            '[{"file":"Kelas 350-359.pdf","page":22,"raw_title":"355.0335598 Kebijakan Militer Indonesia"}]'::jsonb,
            22,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '355.509598'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '355.509598',
            'Pendidikan dan Latihan Kemiliteran di Indonesia',
            NULL,
            '355.509598 Pendidikan dan Latihan Kemiliteran di Indonesia',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '355.5' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Administrasi Negara dan Ilmu Kemiliteran"}]'::jsonb,
            '[{"file":"Kelas 350-359.pdf","page":27,"raw_title":"355.509598 Pendidikan dan Latihan Kemiliteran di Indonesia"}]'::jsonb,
            27,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '355.00711598'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '355.00711598',
            'Pendidikan Militer di Indonesia',
            NULL,
            '355.00711598 Pendidikan Militer di Indonesia',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '355.0071' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Administrasi Negara dan Ilmu Kemiliteran"},{"type":"note","text":"Sekolah kemiliteran di Indonesia, akademi militer di Indonesia masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 350-359.pdf","page":18,"raw_title":"355.00711598 Pendidikan Militer di Indonesia"}]'::jsonb,
            18,
            'Sekolah kemiliteran di Indonesia, akademi militer di Indonesia masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '358.174'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '358.174',
            'Strategi Perang Bintang',
            NULL,
            '358.174 Strategi Perang Bintang',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '358.1' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Administrasi Negara dan Ilmu Kemiliteran"}]'::jsonb,
            '[{"file":"Kelas 350-359.pdf","page":29,"raw_title":"358.174 Strategi Perang Bintang"}]'::jsonb,
            29,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '358.409598'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '358.409598',
            'Angkatan Udara Republik Indonesia',
            NULL,
            '358.409598 Angkatan Udara Republik Indonesia',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '358.4' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Administrasi Negara dan Ilmu Kemiliteran"},{"type":"note","text":"TNI Angkatan Udara/TNI AU masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 350-359.pdf","page":29,"raw_title":"358.409598 Angkatan Udara Republik Indonesia"}]'::jsonb,
            29,
            'TNI Angkatan Udara/TNI AU masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '359.96'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '359.96',
            'Marinir',
            NULL,
            '359.96 Marinir',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '359.9' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Administrasi Negara dan Ilmu Kemiliteran"},{"type":"note","text":"Pasukan katak masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 350-359.pdf","page":30,"raw_title":"359.96 Marinir"}]'::jsonb,
            30,
            'Pasukan katak masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    RAISE NOTICE 'DDC 355–359 (Ilmu Kemiliteran & Pertahanan) Selesai: % baru dimasukkan, % dilewati.', v_inserted_count, v_skipped_count;
END $$;
