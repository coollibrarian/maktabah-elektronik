-- ====================================================================
-- Maktabah Elektronik — DDC 460–489 (Bahasa Spanyol, Portugis, Latin, Yunani & Helenik) (Bagian 03 dari 04)
-- Total Entri: 134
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
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '460'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '460',
            'Bahasa Spanyol, Bahasa Portugis, Bahasa Galisia',
            NULL,
            '460 Bahasa Spanyol, Bahasa Portugis, Bahasa Galisia',
            2,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '400' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Bahasa Spanyol, Bahasa Portugis, Bahasa Galisia"},{"type":"note","text":"Karya komprehensif tentang bahasa Spanyol masuk ke kelas ini."},{"type":"note","text":"Karya komprehensif tentang bahasa dan sastra Spanyol masuk ke kelas ini."},{"type":"exclusion_note","text":"Jangan digunakan untuk karya komprehensif tentang bahasa Portugis; kelaskan di 469."},{"type":"exclusion_note","text":"Jangan digunakan untuk karya komprehensif tentang bahasa Galisia; kelaskan di 469.9."}]'::jsonb,
            '[{"file":"Kelas 460-469.pdf","page":1,"raw_title":"460 Bahasa Spanyol, Bahasa Portugis, Bahasa Galisia"}]'::jsonb,
            1,
            'Karya komprehensif tentang bahasa Spanyol masuk ke kelas ini.
Karya komprehensif tentang bahasa dan sastra Spanyol masuk ke kelas ini.
Jangan digunakan untuk karya komprehensif tentang bahasa Portugis; kelaskan di 469.
Jangan digunakan untuk karya komprehensif tentang bahasa Galisia; kelaskan di 469.9.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '470'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '470',
            'Bahasa Latin dan Bahasa-bahasa Italic Latin',
            NULL,
            '470 Bahasa Latin dan Bahasa-bahasa Italic Latin',
            2,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '400' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Bahasa Latin dan Bahasa-bahasa Italic Latin"},{"type":"note","text":"Karya komprehensif tentang bahasa Latin masuk ke kelas ini."},{"type":"note","text":"Karya komprehensif tentang bahasa dan sastra Latin masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 470-479.pdf","page":1,"raw_title":"470 Bahasa Latin dan Bahasa-bahasa Italic Latin"}]'::jsonb,
            1,
            'Karya komprehensif tentang bahasa Latin masuk ke kelas ini.
Karya komprehensif tentang bahasa dan sastra Latin masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '479.4'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '479.4',
            'Bahasa Falisca, Lanuvia, Praenestia, Venetic *',
            NULL,
            '479.4 Bahasa Falisca, Lanuvia, Praenestia, Venetic *',
            2,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '400' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Bahasa Latin dan Bahasa-bahasa Italic Latin"},{"type":"note","text":"Tambahkan pada nomor dasar berdasarkan instruksi seperti pada nomor 420 - 490."},{"type":"example","text":"Contoh: tata bahasa Venetic 479.45."}]'::jsonb,
            '[{"file":"Kelas 470-479.pdf","page":4,"raw_title":"479.4 Bahasa Falisca, Lanuvia, Praenestia, Venetic *"}]'::jsonb,
            4,
            'Tambahkan pada nomor dasar berdasarkan instruksi seperti pada nomor 420 - 490.
Contoh: tata bahasa Venetic 479.45.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '479.7'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '479.7',
            'Bahasa Sabellia *',
            NULL,
            '479.7 Bahasa Sabellia *',
            2,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '400' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Bahasa Latin dan Bahasa-bahasa Italic Latin"},{"type":"note","text":"Karya komprehensif tentang bahasa dan sastra Sabellia masuk ke kelas ini."},{"type":"note","text":"Tambahkan pada nomor dasar berdasarkan instruksi seperti pada nomor 420 - 490."},{"type":"example","text":"Contoh: fonologi bahasa Sabellia 479.715."}]'::jsonb,
            '[{"file":"Kelas 470-479.pdf","page":4,"raw_title":"479.7 Bahasa Sabellia *"}]'::jsonb,
            4,
            'Karya komprehensif tentang bahasa dan sastra Sabellia masuk ke kelas ini.
Tambahkan pada nomor dasar berdasarkan instruksi seperti pada nomor 420 - 490.
Contoh: fonologi bahasa Sabellia 479.715.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '479.9'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '479.9',
            'Bahasa Umbria *',
            NULL,
            '479.9 Bahasa Umbria *',
            2,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '400' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Bahasa Latin dan Bahasa-bahasa Italic Latin"},{"type":"note","text":"Karya komprehensif tentang bahasa dan sastra Umbria masuk ke kelas ini."},{"type":"note","text":"Tambahkan pada nomor dasar berdasarkan instruksi seperti pada nomor 420 - 490."},{"type":"example","text":"Contoh: kamus bahasa Umbria 479.93."},{"type":"note","text":"*Keterangan: tambahkan nomor dasar masing-masing berdasarkan instruksi seperti pada nomor 420 - 490."}]'::jsonb,
            '[{"file":"Kelas 470-479.pdf","page":4,"raw_title":"479.9 Bahasa Umbria *"}]'::jsonb,
            4,
            'Karya komprehensif tentang bahasa dan sastra Umbria masuk ke kelas ini.
Tambahkan pada nomor dasar berdasarkan instruksi seperti pada nomor 420 - 490.
Contoh: kamus bahasa Umbria 479.93.
*Keterangan: tambahkan nomor dasar masing-masing berdasarkan instruksi seperti pada nomor 420 - 490.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '480'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '480',
            'Bahasa Yunani Klasik dan Bahasa-bahasa Helenik',
            NULL,
            '480 Bahasa Yunani Klasik dan Bahasa-bahasa Helenik',
            2,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '400' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Bahasa Yunani Klasik dan Bahasa-bahasa Helenik"},{"type":"note","text":"Karya komprehensif tentang bahasa Helenik dan bahasa Yunani Kuno masuk ke kelas ini."},{"type":"note","text":"Karya komprehensif tentang bahasa dan sastra Helenik dan Yunani Kuno masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 480-489.pdf","page":1,"raw_title":"480 Bahasa Yunani Klasik dan Bahasa-bahasa Helenik"}]'::jsonb,
            1,
            'Karya komprehensif tentang bahasa Helenik dan bahasa Yunani Kuno masuk ke kelas ini.
Karya komprehensif tentang bahasa dan sastra Helenik dan Yunani Kuno masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '487.1'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '487.1',
            'Bahasa Yunani Praklasik',
            NULL,
            '487.1 Bahasa Yunani Praklasik',
            2,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '400' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Bahasa Yunani Klasik dan Bahasa-bahasa Helenik"},{"type":"note","text":"Bahasa Yunani Myceanea masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 480-489.pdf","page":3,"raw_title":"487.1 Bahasa Yunani Praklasik"}]'::jsonb,
            3,
            'Bahasa Yunani Myceanea masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '487.3'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '487.3',
            'Bahasa Yunani Posklasik',
            NULL,
            '487.3 Bahasa Yunani Posklasik',
            2,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '400' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Bahasa Yunani Klasik dan Bahasa-bahasa Helenik"},{"type":"note","text":"Bahasa Yunani Byzantium masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 480-489.pdf","page":3,"raw_title":"487.3 Bahasa Yunani Posklasik"}]'::jsonb,
            3,
            'Bahasa Yunani Byzantium masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '487.4'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '487.4',
            'Bahasa Koine, Bahasa Yunani Helenistik',
            NULL,
            '487.4 Bahasa Koine, Bahasa Yunani Helenistik',
            2,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '400' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Bahasa Yunani Klasik dan Bahasa-bahasa Helenik"},{"type":"note","text":"Bahasa Yunani Biblical masuk ke kelas ini."},{"type":"note","text":"Pemakaian Bahasa Yunani Klasik"}]'::jsonb,
            '[{"file":"Kelas 480-489.pdf","page":4,"raw_title":"487.4 Bahasa Koine, Bahasa Yunani Helenistik"}]'::jsonb,
            4,
            'Bahasa Yunani Biblical masuk ke kelas ini.
Pemakaian Bahasa Yunani Klasik'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '489.3'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '489.3',
            'Bahasa Yunani Modern *',
            NULL,
            '489.3 Bahasa Yunani Modern *',
            2,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '400' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Bahasa Yunani Klasik dan Bahasa-bahasa Helenik"},{"type":"note","text":"Demotic, Katharevusa masuk ke kelas ini."},{"type":"note","text":"Karya komprehensif tentang bahasa dan sastra Yunani Modern masuk ke kelas ini."},{"type":"note","text":"Tambahkan pada nomor dasar berdasarkan instruksi seperti pada nomor 420 - 490."},{"type":"example","text":"Contoh: kamus bahasa Yunani Modern 489.33; tata bahasa Yunani Modern 489.35."},{"type":"note","text":"*Keterangan: tambahkan nomor dasar masing-masing berdasarkan instruksi seperti pada nomor 420 - 490."}]'::jsonb,
            '[{"file":"Kelas 480-489.pdf","page":4,"raw_title":"489.3 Bahasa Yunani Modern *"}]'::jsonb,
            4,
            'Demotic, Katharevusa masuk ke kelas ini.
Karya komprehensif tentang bahasa dan sastra Yunani Modern masuk ke kelas ini.
Tambahkan pada nomor dasar berdasarkan instruksi seperti pada nomor 420 - 490.
Contoh: kamus bahasa Yunani Modern 489.33; tata bahasa Yunani Modern 489.35.
*Keterangan: tambahkan nomor dasar masing-masing berdasarkan instruksi seperti pada nomor 420 - 490.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '460.1'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '460.1',
            'Filsafat dan Teori dalam Bahasa Spanyol',
            NULL,
            '460.1 Filsafat dan Teori dalam Bahasa Spanyol',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '460' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Bahasa Spanyol, Bahasa Portugis, Bahasa Galisia"}]'::jsonb,
            '[{"file":"Kelas 460-469.pdf","page":1,"raw_title":"460.1 Filsafat dan Teori dalam Bahasa Spanyol"}]'::jsonb,
            1,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '460.1 - 460.9'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '460.1 - 460.9',
            'Subdivisi Standar dari Bahasa Spanyol',
            NULL,
            '460.1 - 460.9 Subdivisi Standar dari Bahasa Spanyol',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '460' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'number_range',
            'verified',
            'pending',
            TRUE,
            FALSE,
            '[{"type":"group_header","text":"Bahasa Spanyol, Bahasa Portugis, Bahasa Galisia"}]'::jsonb,
            '[{"file":"Kelas 460-469.pdf","page":1,"raw_title":"460.1 - 460.9 Subdivisi Standar dari Bahasa Spanyol"}]'::jsonb,
            1,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '460.5'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '460.5',
            'Terbitan Berseri Bahasa Spanyol, Terbitan Berkala Bahasa Spanyol',
            NULL,
            '460.5 Terbitan Berseri Bahasa Spanyol, Terbitan Berkala Bahasa Spanyol',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '460' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Bahasa Spanyol, Bahasa Portugis, Bahasa Galisia"},{"type":"note","text":"Majalah bahasa Spanyol, jurnal bahasa Spanyol, buletin bahasa Spanyol masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 460-469.pdf","page":1,"raw_title":"460.5 Terbitan Berseri Bahasa Spanyol, Terbitan Berkala Bahasa Spanyol"}]'::jsonb,
            1,
            'Majalah bahasa Spanyol, jurnal bahasa Spanyol, buletin bahasa Spanyol masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '460.7'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '460.7',
            'Pendidikan Bahasa Spanyol, Pelatihan Bahasa Spanyol',
            NULL,
            '460.7 Pendidikan Bahasa Spanyol, Pelatihan Bahasa Spanyol',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '460' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Bahasa Spanyol, Bahasa Portugis, Bahasa Galisia"}]'::jsonb,
            '[{"file":"Kelas 460-469.pdf","page":1,"raw_title":"460.7 Pendidikan Bahasa Spanyol, Pelatihan Bahasa Spanyol"}]'::jsonb,
            1,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '461'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '461',
            'Sistem Tulisan dalam Bahasa Spanyol Baku, Sistem Penulisan dalam Bahasa Spanyol Baku',
            NULL,
            '461 Sistem Tulisan dalam Bahasa Spanyol Baku, Sistem Penulisan dalam Bahasa Spanyol Baku',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '460' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Bahasa Spanyol, Bahasa Portugis, Bahasa Galisia"},{"type":"note","text":"Kemampuan menulis dalam bahasa Spanyol masuk ke kelas ini."},{"type":"note","text":"Tambahkan pada nomor dasar 46 notasi 1 - 8 dari Tabel 4 ."},{"type":"example","text":"Contoh: fonologi dalam bahasa Spanyol 461.5 (bukan 460.15)."}]'::jsonb,
            '[{"file":"Kelas 460-469.pdf","page":2,"raw_title":"461 Sistem Tulisan dalam Bahasa Spanyol Baku, Sistem Penulisan dalam Bahasa Spanyol Baku"}]'::jsonb,
            2,
            'Kemampuan menulis dalam bahasa Spanyol masuk ke kelas ini.
Tambahkan pada nomor dasar 46 notasi 1 - 8 dari Tabel 4 .
Contoh: fonologi dalam bahasa Spanyol 461.5 (bukan 460.15).'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '462'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '462',
            'Etimologi Bahasa Spanyol Baku',
            NULL,
            '462 Etimologi Bahasa Spanyol Baku',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '460' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Bahasa Spanyol, Bahasa Portugis, Bahasa Galisia"},{"type":"note","text":"Kamus Bahasa Spanyol Baku"}]'::jsonb,
            '[{"file":"Kelas 460-469.pdf","page":2,"raw_title":"462 Etimologi Bahasa Spanyol Baku"}]'::jsonb,
            2,
            'Kamus Bahasa Spanyol Baku'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '463'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '463',
            'Kamus Bahasa Spanyol Baku',
            NULL,
            '463 Kamus Bahasa Spanyol Baku',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '460' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Bahasa Spanyol, Bahasa Portugis, Bahasa Galisia"}]'::jsonb,
            '[{"file":"Kelas 460-469.pdf","page":2,"raw_title":"463 Kamus Bahasa Spanyol Baku"}]'::jsonb,
            2,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '464'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '464',
            'Tidak Digunakan',
            NULL,
            '464 Tidak Digunakan',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '460' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'deprecated',
            'pending',
            TRUE,
            FALSE,
            '[{"type":"group_header","text":"Bahasa Spanyol, Bahasa Portugis, Bahasa Galisia"},{"type":"note","text":"Tata Bahasa dalam Bahasa Spanyol Baku"}]'::jsonb,
            '[{"file":"Kelas 460-469.pdf","page":3,"raw_title":"464 Tidak Digunakan"}]'::jsonb,
            3,
            'Tata Bahasa dalam Bahasa Spanyol Baku'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '465'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '465',
            'Tata Bahasa dalam Bahasa Spanyol Baku, Sintaks, Sintaksis, Tata Kalimat, Tata Kata dalam Bahasa Spanyol Baku',
            NULL,
            '465 Tata Bahasa dalam Bahasa Spanyol Baku, Sintaks, Sintaksis, Tata Kalimat, Tata Kata dalam Bahasa Spanyol Baku',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '460' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Bahasa Spanyol, Bahasa Portugis, Bahasa Galisia"}]'::jsonb,
            '[{"file":"Kelas 460-469.pdf","page":3,"raw_title":"465 Tata Bahasa dalam Bahasa Spanyol Baku, Sintaks, Sintaksis, Tata Kalimat, Tata Kata dalam Bahasa Spanyol Baku"}]'::jsonb,
            3,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '466'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '466',
            'Tidak Digunakan',
            NULL,
            '466 Tidak Digunakan',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '460' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'deprecated',
            'pending',
            TRUE,
            FALSE,
            '[{"type":"group_header","text":"Bahasa Spanyol, Bahasa Portugis, Bahasa Galisia"},{"type":"note","text":"Sejarah dan Variasi Bahasa Spanyol"}]'::jsonb,
            '[{"file":"Kelas 460-469.pdf","page":3,"raw_title":"466 Tidak Digunakan"}]'::jsonb,
            3,
            'Sejarah dan Variasi Bahasa Spanyol'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '467'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '467',
            'Sejarah Bahasa Spanyol, Variasi dalam Bahasa Spanyol',
            NULL,
            '467 Sejarah Bahasa Spanyol, Variasi dalam Bahasa Spanyol',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '460' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Bahasa Spanyol, Bahasa Portugis, Bahasa Galisia"}]'::jsonb,
            '[{"file":"Kelas 460-469.pdf","page":3,"raw_title":"467 Sejarah Bahasa Spanyol, Variasi dalam Bahasa Spanyol"}]'::jsonb,
            3,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '468'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '468',
            'Pemakaian Bahasa Spanyol Baku, Penggunaan Bahasa Spanyol Baku',
            NULL,
            '468 Pemakaian Bahasa Spanyol Baku, Penggunaan Bahasa Spanyol Baku',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '460' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Bahasa Spanyol, Bahasa Portugis, Bahasa Galisia"},{"type":"note","text":"Percakapan dengan bahasa Spanyol masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 460-469.pdf","page":4,"raw_title":"468 Pemakaian Bahasa Spanyol Baku, Penggunaan Bahasa Spanyol Baku"}]'::jsonb,
            4,
            'Percakapan dengan bahasa Spanyol masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '469'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '469',
            'Bahasa Portugis, Bahasa Portugal',
            NULL,
            '469 Bahasa Portugis, Bahasa Portugal',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '460' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Bahasa Spanyol, Bahasa Portugis, Bahasa Galisia"},{"type":"note","text":"Karya komprehensif tentang bahasa bahasa Portugis, karya komprehensif tentang bahasa Portugal masuk ke kelas ini."},{"type":"note","text":"Karya komprehensif tentang bahasa dan sastra Portugis, karya komprehensif tentang bahasa dan sastra Portugal masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 460-469.pdf","page":4,"raw_title":"469 Bahasa Portugis, Bahasa Portugal"}]'::jsonb,
            4,
            'Karya komprehensif tentang bahasa bahasa Portugis, karya komprehensif tentang bahasa Portugal masuk ke kelas ini.
Karya komprehensif tentang bahasa dan sastra Portugis, karya komprehensif tentang bahasa dan sastra Portugal masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '470.1'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '470.1',
            'Filsafat dan Teori dalam Bahasa Latin',
            NULL,
            '470.1 Filsafat dan Teori dalam Bahasa Latin',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '470' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Bahasa Latin dan Bahasa-bahasa Italic Latin"}]'::jsonb,
            '[{"file":"Kelas 470-479.pdf","page":1,"raw_title":"470.1 Filsafat dan Teori dalam Bahasa Latin"}]'::jsonb,
            1,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '470.1 - 470.9'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '470.1 - 470.9',
            'Subdivisi Standar dari Bahasa Latin',
            NULL,
            '470.1 - 470.9 Subdivisi Standar dari Bahasa Latin',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '470' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'number_range',
            'verified',
            'pending',
            TRUE,
            FALSE,
            '[{"type":"group_header","text":"Bahasa Latin dan Bahasa-bahasa Italic Latin"}]'::jsonb,
            '[{"file":"Kelas 470-479.pdf","page":1,"raw_title":"470.1 - 470.9 Subdivisi Standar dari Bahasa Latin"}]'::jsonb,
            1,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '470.5'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '470.5',
            'Terbitan Berseri Bahasa Latin, Terbitan Berkala Bahasa Latin',
            NULL,
            '470.5 Terbitan Berseri Bahasa Latin, Terbitan Berkala Bahasa Latin',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '470' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Bahasa Latin dan Bahasa-bahasa Italic Latin"},{"type":"note","text":"Majalah bahasa Latin, jurnal bahasa Latin, buletin bahasa Latin masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 470-479.pdf","page":1,"raw_title":"470.5 Terbitan Berseri Bahasa Latin, Terbitan Berkala Bahasa Latin"}]'::jsonb,
            1,
            'Majalah bahasa Latin, jurnal bahasa Latin, buletin bahasa Latin masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '470.7'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '470.7',
            'Pendidikan Bahasa Latin, Pelatihan Bahasa Latin',
            NULL,
            '470.7 Pendidikan Bahasa Latin, Pelatihan Bahasa Latin',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '470' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Bahasa Latin dan Bahasa-bahasa Italic Latin"}]'::jsonb,
            '[{"file":"Kelas 470-479.pdf","page":1,"raw_title":"470.7 Pendidikan Bahasa Latin, Pelatihan Bahasa Latin"}]'::jsonb,
            1,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '471'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '471',
            'Sistem Tulisan dalam Bahasa Latin Klasik, Sistem Penulisan dalam Bahasa Latin Klasik',
            NULL,
            '471 Sistem Tulisan dalam Bahasa Latin Klasik, Sistem Penulisan dalam Bahasa Latin Klasik',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '470' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Bahasa Latin dan Bahasa-bahasa Italic Latin"},{"type":"note","text":"Kemampuan menulis dalam bahasa Latin masuk ke kelas ini."},{"type":"note","text":"Tambahkan pada nomor dasar 47 notasi 1 - 8 dari Tabel 4 ."},{"type":"example","text":"Contoh: fonologi dalam bahasa Latin 471.5 (bukan 470.15)."}]'::jsonb,
            '[{"file":"Kelas 470-479.pdf","page":2,"raw_title":"471 Sistem Tulisan dalam Bahasa Latin Klasik, Sistem Penulisan dalam Bahasa Latin Klasik"}]'::jsonb,
            2,
            'Kemampuan menulis dalam bahasa Latin masuk ke kelas ini.
Tambahkan pada nomor dasar 47 notasi 1 - 8 dari Tabel 4 .
Contoh: fonologi dalam bahasa Latin 471.5 (bukan 470.15).'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '472'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '472',
            'Etimologi Bahasa Latin Klasik',
            NULL,
            '472 Etimologi Bahasa Latin Klasik',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '470' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Bahasa Latin dan Bahasa-bahasa Italic Latin"},{"type":"note","text":"Kamus Bahasa Latin Klasik"}]'::jsonb,
            '[{"file":"Kelas 470-479.pdf","page":2,"raw_title":"472 Etimologi Bahasa Latin Klasik"}]'::jsonb,
            2,
            'Kamus Bahasa Latin Klasik'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '473'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '473',
            'Kamus Bahasa Latin Klasik',
            NULL,
            '473 Kamus Bahasa Latin Klasik',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '470' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Bahasa Latin dan Bahasa-bahasa Italic Latin"}]'::jsonb,
            '[{"file":"Kelas 470-479.pdf","page":2,"raw_title":"473 Kamus Bahasa Latin Klasik"}]'::jsonb,
            2,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '474'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '474',
            'Tidak Digunakan',
            NULL,
            '474 Tidak Digunakan',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '470' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'deprecated',
            'pending',
            TRUE,
            FALSE,
            '[{"type":"group_header","text":"Bahasa Latin dan Bahasa-bahasa Italic Latin"},{"type":"note","text":"Tata Bahasa dalam Bahasa Latin Klasik"}]'::jsonb,
            '[{"file":"Kelas 470-479.pdf","page":3,"raw_title":"474 Tidak Digunakan"}]'::jsonb,
            3,
            'Tata Bahasa dalam Bahasa Latin Klasik'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '475'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '475',
            'Tata Bahasa dalam Bahasa Latin Klasik, Sintaks, Sintaksis, Tata Kalimat, Tata Kata dalam Bahasa Latin Klasik',
            NULL,
            '475 Tata Bahasa dalam Bahasa Latin Klasik, Sintaks, Sintaksis, Tata Kalimat, Tata Kata dalam Bahasa Latin Klasik',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '470' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Bahasa Latin dan Bahasa-bahasa Italic Latin"}]'::jsonb,
            '[{"file":"Kelas 470-479.pdf","page":3,"raw_title":"475 Tata Bahasa dalam Bahasa Latin Klasik, Sintaks, Sintaksis, Tata Kalimat, Tata Kata dalam Bahasa Latin Klasik"}]'::jsonb,
            3,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '476'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '476',
            'Tidak Digunakan',
            NULL,
            '476 Tidak Digunakan',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '470' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'deprecated',
            'pending',
            TRUE,
            FALSE,
            '[{"type":"group_header","text":"Bahasa Latin dan Bahasa-bahasa Italic Latin"},{"type":"note","text":"Bahasa Latin Kuno"}]'::jsonb,
            '[{"file":"Kelas 470-479.pdf","page":3,"raw_title":"476 Tidak Digunakan"}]'::jsonb,
            3,
            'Bahasa Latin Kuno'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '477'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '477',
            'Bahasa Latin Kuno, Bahasa Latin Praklasik, Bahasa Latin Posklasik, Bahasa Vulgar Latin',
            NULL,
            '477 Bahasa Latin Kuno, Bahasa Latin Praklasik, Bahasa Latin Posklasik, Bahasa Vulgar Latin',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '470' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Bahasa Latin dan Bahasa-bahasa Italic Latin"},{"type":"note","text":"Pemakaian Bahasa Latin Klasik"}]'::jsonb,
            '[{"file":"Kelas 470-479.pdf","page":3,"raw_title":"477 Bahasa Latin Kuno, Bahasa Latin Praklasik, Bahasa Latin Posklasik, Bahasa Vulgar Latin"}]'::jsonb,
            3,
            'Pemakaian Bahasa Latin Klasik'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '478'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '478',
            'Pemakaian Bahasa Latin Klasik, Penggunaan Bahasa Latin Klasik',
            NULL,
            '478 Pemakaian Bahasa Latin Klasik, Penggunaan Bahasa Latin Klasik',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '470' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Bahasa Latin dan Bahasa-bahasa Italic Latin"},{"type":"note","text":"Percakapan dengan bahasa Latin masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 470-479.pdf","page":3,"raw_title":"478 Pemakaian Bahasa Latin Klasik, Penggunaan Bahasa Latin Klasik"}]'::jsonb,
            3,
            'Percakapan dengan bahasa Latin masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '480.1'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '480.1',
            'Filsafat dan Teori dalam Bahasa Yunani',
            NULL,
            '480.1 Filsafat dan Teori dalam Bahasa Yunani',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '480' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Bahasa Yunani Klasik dan Bahasa-bahasa Helenik"}]'::jsonb,
            '[{"file":"Kelas 480-489.pdf","page":1,"raw_title":"480.1 Filsafat dan Teori dalam Bahasa Yunani"}]'::jsonb,
            1,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '480.1 - 480.9'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '480.1 - 480.9',
            'Subdivisi Standar dari Bahasa Yunani',
            NULL,
            '480.1 - 480.9 Subdivisi Standar dari Bahasa Yunani',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '480' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'number_range',
            'verified',
            'pending',
            TRUE,
            FALSE,
            '[{"type":"group_header","text":"Bahasa Yunani Klasik dan Bahasa-bahasa Helenik"}]'::jsonb,
            '[{"file":"Kelas 480-489.pdf","page":1,"raw_title":"480.1 - 480.9 Subdivisi Standar dari Bahasa Yunani"}]'::jsonb,
            1,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '480.5'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '480.5',
            'Terbitan Berseri Bahasa Yunani, Terbitan Berkala Bahasa Yunani',
            NULL,
            '480.5 Terbitan Berseri Bahasa Yunani, Terbitan Berkala Bahasa Yunani',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '480' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Bahasa Yunani Klasik dan Bahasa-bahasa Helenik"},{"type":"note","text":"Majalah bahasa Yunani, jurnal bahasa Yunani, buletin bahasa Yunani masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 480-489.pdf","page":1,"raw_title":"480.5 Terbitan Berseri Bahasa Yunani, Terbitan Berkala Bahasa Yunani"}]'::jsonb,
            1,
            'Majalah bahasa Yunani, jurnal bahasa Yunani, buletin bahasa Yunani masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '480.7'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '480.7',
            'Pendidikan Bahasa Yunani, Pelatihan Bahasa Yunani',
            NULL,
            '480.7 Pendidikan Bahasa Yunani, Pelatihan Bahasa Yunani',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '480' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Bahasa Yunani Klasik dan Bahasa-bahasa Helenik"}]'::jsonb,
            '[{"file":"Kelas 480-489.pdf","page":1,"raw_title":"480.7 Pendidikan Bahasa Yunani, Pelatihan Bahasa Yunani"}]'::jsonb,
            1,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '481'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '481',
            'Sistem Tulisan dalam Bahasa Yunani Klasik, Sistem Penulisan dalam Bahasa Yunani Klasik',
            NULL,
            '481 Sistem Tulisan dalam Bahasa Yunani Klasik, Sistem Penulisan dalam Bahasa Yunani Klasik',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '480' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Bahasa Yunani Klasik dan Bahasa-bahasa Helenik"},{"type":"note","text":"Kemampuan menulis dalam bahasa Yunani masuk ke kelas ini."},{"type":"note","text":"Tambahkan pada nomor dasar 48 notasi 1 - 8 dari Tabel 4 ."},{"type":"example","text":"Contoh: fonologi dalam bahasa Yunani 481.5 (bukan 480.15)."}]'::jsonb,
            '[{"file":"Kelas 480-489.pdf","page":2,"raw_title":"481 Sistem Tulisan dalam Bahasa Yunani Klasik, Sistem Penulisan dalam Bahasa Yunani Klasik"}]'::jsonb,
            2,
            'Kemampuan menulis dalam bahasa Yunani masuk ke kelas ini.
Tambahkan pada nomor dasar 48 notasi 1 - 8 dari Tabel 4 .
Contoh: fonologi dalam bahasa Yunani 481.5 (bukan 480.15).'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '482'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '482',
            'Etimologi Bahasa Yunani Klasik',
            NULL,
            '482 Etimologi Bahasa Yunani Klasik',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '480' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Bahasa Yunani Klasik dan Bahasa-bahasa Helenik"},{"type":"note","text":"Kamus Bahasa Yunani Klasik"}]'::jsonb,
            '[{"file":"Kelas 480-489.pdf","page":2,"raw_title":"482 Etimologi Bahasa Yunani Klasik"}]'::jsonb,
            2,
            'Kamus Bahasa Yunani Klasik'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '483'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '483',
            'Kamus Bahasa Yunani Klasik',
            NULL,
            '483 Kamus Bahasa Yunani Klasik',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '480' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Bahasa Yunani Klasik dan Bahasa-bahasa Helenik"}]'::jsonb,
            '[{"file":"Kelas 480-489.pdf","page":2,"raw_title":"483 Kamus Bahasa Yunani Klasik"}]'::jsonb,
            2,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '484'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '484',
            'Tidak Digunakan',
            NULL,
            '484 Tidak Digunakan',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '480' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'deprecated',
            'pending',
            TRUE,
            FALSE,
            '[{"type":"group_header","text":"Bahasa Yunani Klasik dan Bahasa-bahasa Helenik"},{"type":"note","text":"Tata Bahasa dalam Bahasa Yunani Klasik"}]'::jsonb,
            '[{"file":"Kelas 480-489.pdf","page":3,"raw_title":"484 Tidak Digunakan"}]'::jsonb,
            3,
            'Tata Bahasa dalam Bahasa Yunani Klasik'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '485'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '485',
            'Tata Bahasa dalam Bahasa Yunani Klasik, Sintaks, Sintaksis, Tata Kalimat, Tata Kata dalam Bahasa Yunani Klasik',
            NULL,
            '485 Tata Bahasa dalam Bahasa Yunani Klasik, Sintaks, Sintaksis, Tata Kalimat, Tata Kata dalam Bahasa Yunani Klasik',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '480' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Bahasa Yunani Klasik dan Bahasa-bahasa Helenik"}]'::jsonb,
            '[{"file":"Kelas 480-489.pdf","page":3,"raw_title":"485 Tata Bahasa dalam Bahasa Yunani Klasik, Sintaks, Sintaksis, Tata Kalimat, Tata Kata dalam Bahasa Yunani Klasik"}]'::jsonb,
            3,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '486'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '486',
            'Tidak Digunakan',
            NULL,
            '486 Tidak Digunakan',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '480' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'deprecated',
            'pending',
            TRUE,
            FALSE,
            '[{"type":"group_header","text":"Bahasa Yunani Klasik dan Bahasa-bahasa Helenik"},{"type":"note","text":"Bahasa-bahasa Yunani Kuno"}]'::jsonb,
            '[{"file":"Kelas 480-489.pdf","page":3,"raw_title":"486 Tidak Digunakan"}]'::jsonb,
            3,
            'Bahasa-bahasa Yunani Kuno'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '488'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '488',
            'Pemakaian Bahasa Yunani Klasik, Penggunaan Bahasa Yunani Klasik',
            NULL,
            '488 Pemakaian Bahasa Yunani Klasik, Penggunaan Bahasa Yunani Klasik',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '480' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Bahasa Yunani Klasik dan Bahasa-bahasa Helenik"},{"type":"note","text":"Percakapan dengan bahasa Yunani masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 480-489.pdf","page":4,"raw_title":"488 Pemakaian Bahasa Yunani Klasik, Penggunaan Bahasa Yunani Klasik"}]'::jsonb,
            4,
            'Percakapan dengan bahasa Yunani masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '460.14'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '460.14',
            'Semiotik dalam Bahasa Spanyol, Kosakata dalam Bahasa Spanyol',
            NULL,
            '460.14 Semiotik dalam Bahasa Spanyol, Kosakata dalam Bahasa Spanyol',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '460.1' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Bahasa Spanyol, Bahasa Portugis, Bahasa Galisia"}]'::jsonb,
            '[{"file":"Kelas 460-469.pdf","page":1,"raw_title":"460.14 Semiotik dalam Bahasa Spanyol, Kosakata dalam Bahasa Spanyol"}]'::jsonb,
            1,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '460.72'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '460.72',
            'Riset Penelitian Bahasa Spanyol',
            NULL,
            '460.72 Riset Penelitian Bahasa Spanyol',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '460.7' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Bahasa Spanyol, Bahasa Portugis, Bahasa Galisia"},{"type":"note","text":"Sistem Penulisan Bahasa Spanyol"}]'::jsonb,
            '[{"file":"Kelas 460-469.pdf","page":2,"raw_title":"460.72 Riset Penelitian Bahasa Spanyol"}]'::jsonb,
            2,
            'Sistem Penulisan Bahasa Spanyol'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '460.702'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '460.702',
            'Bahasa Portugis Abad Pertengahan',
            NULL,
            '460.702 Bahasa Portugis Abad Pertengahan',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '460.7' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Bahasa Spanyol, Bahasa Portugis, Bahasa Galisia"}]'::jsonb,
            '[{"file":"Kelas 460-469.pdf","page":7,"raw_title":"460.702 Bahasa Portugis Abad Pertengahan"}]'::jsonb,
            7,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '461.5'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '461.5',
            'Fonologi dan Fonetik dalam Bahasa Spanyol Baku, Pelafalan dan Lafal dalam Bahasa Spanyol Baku',
            NULL,
            '461.5 Fonologi dan Fonetik dalam Bahasa Spanyol Baku, Pelafalan dan Lafal dalam Bahasa Spanyol Baku',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '461' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Bahasa Spanyol, Bahasa Portugis, Bahasa Galisia"}]'::jsonb,
            '[{"file":"Kelas 460-469.pdf","page":2,"raw_title":"461.5 Fonologi dan Fonetik dalam Bahasa Spanyol Baku, Pelafalan dan Lafal dalam Bahasa Spanyol Baku"}]'::jsonb,
            2,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '463.1'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '463.1',
            'Kamus Khusus dalam Bahasa Spanyol Baku',
            NULL,
            '463.1 Kamus Khusus dalam Bahasa Spanyol Baku',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '463' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Bahasa Spanyol, Bahasa Portugis, Bahasa Galisia"}]'::jsonb,
            '[{"file":"Kelas 460-469.pdf","page":2,"raw_title":"463.1 Kamus Khusus dalam Bahasa Spanyol Baku"}]'::jsonb,
            2,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '463.2 - 463.9'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '463.2 - 463.9',
            'Kamus Dua Bahasa dengan Definisi dalam Bahasa Spanyol',
            NULL,
            '463.2 - 463.9 Kamus Dua Bahasa dengan Definisi dalam Bahasa Spanyol',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '463' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'number_range',
            'verified',
            'pending',
            TRUE,
            FALSE,
            '[{"type":"group_header","text":"Bahasa Spanyol, Bahasa Portugis, Bahasa Galisia"},{"type":"note","text":"Tambahkan pada nomor dasar 463 notasi 2 - 9 dari Tabel 6 ."},{"type":"example","text":"Contoh: kamus bahasa Spanyol - Jerman 463.31, kamus bahasa Spanyol - Inggris 463.21."},{"type":"example","text":"Contoh: kamus bahasa Spanyol - Indonesia 463.99221 atau nomor opsional 463.1."}]'::jsonb,
            '[{"file":"Kelas 460-469.pdf","page":3,"raw_title":"463.2 - 463.9 Kamus Dua Bahasa dengan Definisi dalam Bahasa Spanyol"}]'::jsonb,
            3,
            'Tambahkan pada nomor dasar 463 notasi 2 - 9 dari Tabel 6 .
Contoh: kamus bahasa Spanyol - Jerman 463.31, kamus bahasa Spanyol - Inggris 463.21.
Contoh: kamus bahasa Spanyol - Indonesia 463.99221 atau nomor opsional 463.1.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '463.028'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '463.028',
            'Leksikografi dalam Bahasa Spanyol Baku',
            NULL,
            '463.028 Leksikografi dalam Bahasa Spanyol Baku',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '463' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Bahasa Spanyol, Bahasa Portugis, Bahasa Galisia"}]'::jsonb,
            '[{"file":"Kelas 460-469.pdf","page":2,"raw_title":"463.028 Leksikografi dalam Bahasa Spanyol Baku"}]'::jsonb,
            2,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '465.5'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '465.5',
            'Kata Benda, Kata Ganti, Kata Sifat, Kata Sandang dalam Bahasa Spanyol Baku',
            NULL,
            '465.5 Kata Benda, Kata Ganti, Kata Sifat, Kata Sandang dalam Bahasa Spanyol Baku',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '465' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Bahasa Spanyol, Bahasa Portugis, Bahasa Galisia"}]'::jsonb,
            '[{"file":"Kelas 460-469.pdf","page":3,"raw_title":"465.5 Kata Benda, Kata Ganti, Kata Sifat, Kata Sandang dalam Bahasa Spanyol Baku"}]'::jsonb,
            3,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '465.6'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '465.6',
            'Kata Kerja dalam Bahasa Spanyol Baku',
            NULL,
            '465.6 Kata Kerja dalam Bahasa Spanyol Baku',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '465' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Bahasa Spanyol, Bahasa Portugis, Bahasa Galisia"}]'::jsonb,
            '[{"file":"Kelas 460-469.pdf","page":3,"raw_title":"465.6 Kata Kerja dalam Bahasa Spanyol Baku"}]'::jsonb,
            3,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '465.9'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '465.9',
            'Morfologi dalam Bahasa Spanyol Baku',
            NULL,
            '465.9 Morfologi dalam Bahasa Spanyol Baku',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '465' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Bahasa Spanyol, Bahasa Portugis, Bahasa Galisia"}]'::jsonb,
            '[{"file":"Kelas 460-469.pdf","page":3,"raw_title":"465.9 Morfologi dalam Bahasa Spanyol Baku"}]'::jsonb,
            3,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '465.76'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '465.76',
            'Kata Keterangan dalam Bahasa Spanyol Baku',
            NULL,
            '465.76 Kata Keterangan dalam Bahasa Spanyol Baku',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '465' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Bahasa Spanyol, Bahasa Portugis, Bahasa Galisia"}]'::jsonb,
            '[{"file":"Kelas 460-469.pdf","page":3,"raw_title":"465.76 Kata Keterangan dalam Bahasa Spanyol Baku"}]'::jsonb,
            3,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '467.01'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '467.01',
            'Bahasa Spanyol Kuno sampai Tahun 1100',
            NULL,
            '467.01 Bahasa Spanyol Kuno sampai Tahun 1100',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '467' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Bahasa Spanyol, Bahasa Portugis, Bahasa Galisia"}]'::jsonb,
            '[{"file":"Kelas 460-469.pdf","page":3,"raw_title":"467.01 Bahasa Spanyol Kuno sampai Tahun 1100"}]'::jsonb,
            3,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '467.02'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '467.02',
            'Bahasa Spanyol Abad Pertengahan',
            NULL,
            '467.02 Bahasa Spanyol Abad Pertengahan',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '467' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Bahasa Spanyol, Bahasa Portugis, Bahasa Galisia"}]'::jsonb,
            '[{"file":"Kelas 460-469.pdf","page":4,"raw_title":"467.02 Bahasa Spanyol Abad Pertengahan"}]'::jsonb,
            4,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '467.9'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '467.9',
            'Dialek Bahasa Spanyol Berdasarkan Letak Geografis',
            NULL,
            '467.9 Dialek Bahasa Spanyol Berdasarkan Letak Geografis',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '467' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Bahasa Spanyol, Bahasa Portugis, Bahasa Galisia"}]'::jsonb,
            '[{"file":"Kelas 460-469.pdf","page":4,"raw_title":"467.9 Dialek Bahasa Spanyol Berdasarkan Letak Geografis"}]'::jsonb,
            4,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '467.44 - 467.99'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '467.44 - 467.99',
            'Dialek Bahasa Spanyol dari Lokasi Tertentu',
            NULL,
            '467.44 - 467.99 Dialek Bahasa Spanyol dari Lokasi Tertentu',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '467' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'number_range',
            'verified',
            'pending',
            TRUE,
            FALSE,
            '[{"type":"group_header","text":"Bahasa Spanyol, Bahasa Portugis, Bahasa Galisia"},{"type":"note","text":"Tambahkan pada nomor dasar 467.9 notasi 4 - 9 dari Tabel 2 ."},{"type":"example","text":"Contoh: bahasa Spanyol dialek Amerika Latin 467.98."},{"type":"note","text":"Pemakaian Bahasa Spanyol Baku"}]'::jsonb,
            '[{"file":"Kelas 460-469.pdf","page":4,"raw_title":"467.44 - 467.99 Dialek Bahasa Spanyol dari Lokasi Tertentu"}]'::jsonb,
            4,
            'Tambahkan pada nomor dasar 467.9 notasi 4 - 9 dari Tabel 2 .
Contoh: bahasa Spanyol dialek Amerika Latin 467.98.
Pemakaian Bahasa Spanyol Baku'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '468.02'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '468.02',
            'Penerjemahan ke dalam Bahasa Spanyol Baku',
            NULL,
            '468.02 Penerjemahan ke dalam Bahasa Spanyol Baku',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '468' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Bahasa Spanyol, Bahasa Portugis, Bahasa Galisia"},{"type":"note","text":"Penafsiran ke dalam bahasa Spanyol baku masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 460-469.pdf","page":4,"raw_title":"468.02 Penerjemahan ke dalam Bahasa Spanyol Baku"}]'::jsonb,
            4,
            'Penafsiran ke dalam bahasa Spanyol baku masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '468.4'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '468.4',
            'Kemampuan Membaca dalam Bahasa Spanyol',
            NULL,
            '468.4 Kemampuan Membaca dalam Bahasa Spanyol',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '468' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Bahasa Spanyol, Bahasa Portugis, Bahasa Galisia"},{"type":"note","text":"Bahasa Portugis, Bahasa Portugal"}]'::jsonb,
            '[{"file":"Kelas 460-469.pdf","page":4,"raw_title":"468.4 Kemampuan Membaca dalam Bahasa Spanyol"}]'::jsonb,
            4,
            'Bahasa Portugis, Bahasa Portugal'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '469.01'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '469.01',
            'Filsafat dan Teori dalam Bahasa Portugis',
            NULL,
            '469.01 Filsafat dan Teori dalam Bahasa Portugis',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '469' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Bahasa Spanyol, Bahasa Portugis, Bahasa Galisia"}]'::jsonb,
            '[{"file":"Kelas 460-469.pdf","page":5,"raw_title":"469.01 Filsafat dan Teori dalam Bahasa Portugis"}]'::jsonb,
            5,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '469.1'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '469.1',
            'Sistem Tulisan Bahasa Portugis Baku, Sistem Penulisan dalam Bahasa Portugis Baku',
            NULL,
            '469.1 Sistem Tulisan Bahasa Portugis Baku, Sistem Penulisan dalam Bahasa Portugis Baku',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '469' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Bahasa Spanyol, Bahasa Portugis, Bahasa Galisia"},{"type":"note","text":"Kemampuan menulis dalam bahasa Portugis masuk ke kelas ini."},{"type":"note","text":"Tambahkan pada nomor dasar 469 notasi 1 - 8 dari Tabel 4 ."},{"type":"example","text":"Contoh: fonologi dalam bahasa Portugis 469.15 (bukan 469.015)."}]'::jsonb,
            '[{"file":"Kelas 460-469.pdf","page":5,"raw_title":"469.1 Sistem Tulisan Bahasa Portugis Baku, Sistem Penulisan dalam Bahasa Portugis Baku"}]'::jsonb,
            5,
            'Kemampuan menulis dalam bahasa Portugis masuk ke kelas ini.
Tambahkan pada nomor dasar 469 notasi 1 - 8 dari Tabel 4 .
Contoh: fonologi dalam bahasa Portugis 469.15 (bukan 469.015).'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '469.01 - 469.09'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '469.01 - 469.09',
            'Subdivisi Standar dari Bahasa Portugis',
            NULL,
            '469.01 - 469.09 Subdivisi Standar dari Bahasa Portugis',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '469' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'number_range',
            'verified',
            'pending',
            TRUE,
            FALSE,
            '[{"type":"group_header","text":"Bahasa Spanyol, Bahasa Portugis, Bahasa Galisia"}]'::jsonb,
            '[{"file":"Kelas 460-469.pdf","page":4,"raw_title":"469.01 - 469.09 Subdivisi Standar dari Bahasa Portugis"}]'::jsonb,
            4,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '469.2'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '469.2',
            'Etimologi Bahasa Portugis Baku',
            NULL,
            '469.2 Etimologi Bahasa Portugis Baku',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '469' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Bahasa Spanyol, Bahasa Portugis, Bahasa Galisia"},{"type":"note","text":"Kamus Bahasa Spanyol Portugis"}]'::jsonb,
            '[{"file":"Kelas 460-469.pdf","page":6,"raw_title":"469.2 Etimologi Bahasa Portugis Baku"}]'::jsonb,
            6,
            'Kamus Bahasa Spanyol Portugis'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '469.3'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '469.3',
            'Kamus Bahasa Portugis Baku',
            NULL,
            '469.3 Kamus Bahasa Portugis Baku',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '469' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Bahasa Spanyol, Bahasa Portugis, Bahasa Galisia"}]'::jsonb,
            '[{"file":"Kelas 460-469.pdf","page":6,"raw_title":"469.3 Kamus Bahasa Portugis Baku"}]'::jsonb,
            6,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '469.4'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '469.4',
            'Tidak Digunakan',
            NULL,
            '469.4 Tidak Digunakan',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '469' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'deprecated',
            'pending',
            TRUE,
            FALSE,
            '[{"type":"group_header","text":"Bahasa Spanyol, Bahasa Portugis, Bahasa Galisia"},{"type":"note","text":"Tata Bahasa dalam Bahasa Portugis Baku"}]'::jsonb,
            '[{"file":"Kelas 460-469.pdf","page":6,"raw_title":"469.4 Tidak Digunakan"}]'::jsonb,
            6,
            'Tata Bahasa dalam Bahasa Portugis Baku'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '469.05'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '469.05',
            'Terbitan Berseri Bahasa Portugis, Terbitan Berkala Bahasa Portugis',
            NULL,
            '469.05 Terbitan Berseri Bahasa Portugis, Terbitan Berkala Bahasa Portugis',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '469' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Bahasa Spanyol, Bahasa Portugis, Bahasa Galisia"},{"type":"note","text":"Majalah bahasa Portugis, jurnal bahasa Portugis, buletin bahasa Portugis masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 460-469.pdf","page":5,"raw_title":"469.05 Terbitan Berseri Bahasa Portugis, Terbitan Berkala Bahasa Portugis"}]'::jsonb,
            5,
            'Majalah bahasa Portugis, jurnal bahasa Portugis, buletin bahasa Portugis masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '469.5'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '469.5',
            'Tata Bahasa dalam Bahasa Portugis Baku, Sintaks, Sintaksis, Tata Kalimat, Tata Kata dalam Bahasa Portugis Baku',
            NULL,
            '469.5 Tata Bahasa dalam Bahasa Portugis Baku, Sintaks, Sintaksis, Tata Kalimat, Tata Kata dalam Bahasa Portugis Baku',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '469' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Bahasa Spanyol, Bahasa Portugis, Bahasa Galisia"}]'::jsonb,
            '[{"file":"Kelas 460-469.pdf","page":6,"raw_title":"469.5 Tata Bahasa dalam Bahasa Portugis Baku, Sintaks, Sintaksis, Tata Kalimat, Tata Kata dalam Bahasa Portugis Baku"}]'::jsonb,
            6,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '469.6'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '469.6',
            'Tidak Digunakan',
            NULL,
            '469.6 Tidak Digunakan',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '469' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'deprecated',
            'pending',
            TRUE,
            FALSE,
            '[{"type":"group_header","text":"Bahasa Spanyol, Bahasa Portugis, Bahasa Galisia"},{"type":"note","text":"Sejarah dan Variasi Bahasa Portugis"}]'::jsonb,
            '[{"file":"Kelas 460-469.pdf","page":7,"raw_title":"469.6 Tidak Digunakan"}]'::jsonb,
            7,
            'Sejarah dan Variasi Bahasa Portugis'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '469.07'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '469.07',
            'Pendidikan Bahasa Portugis, Pelatihan Bahasa Portugis',
            NULL,
            '469.07 Pendidikan Bahasa Portugis, Pelatihan Bahasa Portugis',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '469' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Bahasa Spanyol, Bahasa Portugis, Bahasa Galisia"}]'::jsonb,
            '[{"file":"Kelas 460-469.pdf","page":5,"raw_title":"469.07 Pendidikan Bahasa Portugis, Pelatihan Bahasa Portugis"}]'::jsonb,
            5,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '469.7'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '469.7',
            'Sejarah Bahasa Spanyol, Variasi dalam Bahasa Portugis',
            NULL,
            '469.7 Sejarah Bahasa Spanyol, Variasi dalam Bahasa Portugis',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '469' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Bahasa Spanyol, Bahasa Portugis, Bahasa Galisia"}]'::jsonb,
            '[{"file":"Kelas 460-469.pdf","page":7,"raw_title":"469.7 Sejarah Bahasa Spanyol, Variasi dalam Bahasa Portugis"}]'::jsonb,
            7,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '469.8'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '469.8',
            'Pemakaian Bahasa Portugis Baku, Penggunaan Bahasa Portugis Baku',
            NULL,
            '469.8 Pemakaian Bahasa Portugis Baku, Penggunaan Bahasa Portugis Baku',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '469' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Bahasa Spanyol, Bahasa Portugis, Bahasa Galisia"},{"type":"note","text":"Percakapan dengan bahasa Portugis masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 460-469.pdf","page":8,"raw_title":"469.8 Pemakaian Bahasa Portugis Baku, Penggunaan Bahasa Portugis Baku"}]'::jsonb,
            8,
            'Percakapan dengan bahasa Portugis masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '469.9'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '469.9',
            'Bahasa Galisia, Bahasa Gallega *',
            NULL,
            '469.9 Bahasa Galisia, Bahasa Gallega *',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '469' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Bahasa Spanyol, Bahasa Portugis, Bahasa Galisia"},{"type":"note","text":"Karya komprehensif tentang bahasa Galisia dan Gallega masuk ke kelas ini."},{"type":"note","text":"Karya komprehensif tentang bahasa dan sastra Galisia masuk ke kelas ini."},{"type":"note","text":"Tambahkan pada nomor dasar berdasarkan instruksi seperti pada nomor 420 - 490."},{"type":"example","text":"Contoh: tata bahasa Galisia 459.5; kamus bahasa Gallega 469.93."},{"type":"note","text":"*Keterangan: tambahkan nomor dasar masing-masing berdasarkan instruksi seperti pada nomor 420 - 490."}]'::jsonb,
            '[{"file":"Kelas 460-469.pdf","page":8,"raw_title":"469.9 Bahasa Galisia, Bahasa Gallega *"}]'::jsonb,
            8,
            'Karya komprehensif tentang bahasa Galisia dan Gallega masuk ke kelas ini.
Karya komprehensif tentang bahasa dan sastra Galisia masuk ke kelas ini.
Tambahkan pada nomor dasar berdasarkan instruksi seperti pada nomor 420 - 490.
Contoh: tata bahasa Galisia 459.5; kamus bahasa Gallega 469.93.
*Keterangan: tambahkan nomor dasar masing-masing berdasarkan instruksi seperti pada nomor 420 - 490.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '469.32 - 469.39'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '469.32 - 469.39',
            'Kamus Dua Bahasa dengan Definisi dalam Bahasa Portugis',
            NULL,
            '469.32 - 469.39 Kamus Dua Bahasa dengan Definisi dalam Bahasa Portugis',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '469' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'number_range',
            'verified',
            'pending',
            TRUE,
            FALSE,
            '[{"type":"group_header","text":"Bahasa Spanyol, Bahasa Portugis, Bahasa Galisia"},{"type":"note","text":"Tambahkan pada nomor dasar 469.3 notasi 2 - 9 dari Tabel 6 ."},{"type":"example","text":"Contoh: kamus bahasa Portugis - Jerman 469.331, kamus bahasa Portugis - Inggris 469.321."},{"type":"example","text":"Contoh: kamus bahasa Portugis - Indonesia 469.399221 atau nomor opsional 469.31."}]'::jsonb,
            '[{"file":"Kelas 460-469.pdf","page":6,"raw_title":"469.32 - 469.39 Kamus Dua Bahasa dengan Definisi dalam Bahasa Portugis"}]'::jsonb,
            6,
            'Tambahkan pada nomor dasar 469.3 notasi 2 - 9 dari Tabel 6 .
Contoh: kamus bahasa Portugis - Jerman 469.331, kamus bahasa Portugis - Inggris 469.321.
Contoh: kamus bahasa Portugis - Indonesia 469.399221 atau nomor opsional 469.31.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '469.795 - 469.797'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '469.795 - 469.797',
            'Dialek Bahasa Portugis di Asia, Afrika, Amerika Utara',
            NULL,
            '469.795 - 469.797 Dialek Bahasa Portugis di Asia, Afrika, Amerika Utara',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '469' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'number_range',
            'verified',
            'pending',
            TRUE,
            FALSE,
            '[{"type":"group_header","text":"Bahasa Spanyol, Bahasa Portugis, Bahasa Galisia"},{"type":"note","text":"Tambahkan pada nomor dasar 469.79 notasi 5 - 7 dari Tabel 2 ."},{"type":"example","text":"Contoh: bahasa Portugis dialek Timor Timur 469.795987."}]'::jsonb,
            '[{"file":"Kelas 460-469.pdf","page":7,"raw_title":"469.795 - 469.797 Dialek Bahasa Portugis di Asia, Afrika, Amerika Utara"}]'::jsonb,
            7,
            'Tambahkan pada nomor dasar 469.79 notasi 5 - 7 dari Tabel 2 .
Contoh: bahasa Portugis dialek Timor Timur 469.795987.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '470.14'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '470.14',
            'Semiotik dalam Bahasa Latin, Kosakata dalam Bahasa Latin',
            NULL,
            '470.14 Semiotik dalam Bahasa Latin, Kosakata dalam Bahasa Latin',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '470.1' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Bahasa Latin dan Bahasa-bahasa Italic Latin"}]'::jsonb,
            '[{"file":"Kelas 470-479.pdf","page":1,"raw_title":"470.14 Semiotik dalam Bahasa Latin, Kosakata dalam Bahasa Latin"}]'::jsonb,
            1,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '470.72'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '470.72',
            'Riset Penelitian Bahasa Latin',
            NULL,
            '470.72 Riset Penelitian Bahasa Latin',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '470.7' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Bahasa Latin dan Bahasa-bahasa Italic Latin"},{"type":"note","text":"Sistem Penulisan Bahasa Latin Klasik"}]'::jsonb,
            '[{"file":"Kelas 470-479.pdf","page":1,"raw_title":"470.72 Riset Penelitian Bahasa Latin"}]'::jsonb,
            1,
            'Sistem Penulisan Bahasa Latin Klasik'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '471.5'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '471.5',
            'Fonologi dan Fonetik dalam Bahasa Latin Klasik',
            NULL,
            '471.5 Fonologi dan Fonetik dalam Bahasa Latin Klasik',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '471' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Bahasa Latin dan Bahasa-bahasa Italic Latin"}]'::jsonb,
            '[{"file":"Kelas 470-479.pdf","page":2,"raw_title":"471.5 Fonologi dan Fonetik dalam Bahasa Latin Klasik"}]'::jsonb,
            2,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '473.1'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '473.1',
            'Kamus Khusus dalam Bahasa Latin Klasik',
            NULL,
            '473.1 Kamus Khusus dalam Bahasa Latin Klasik',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '473' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Bahasa Latin dan Bahasa-bahasa Italic Latin"}]'::jsonb,
            '[{"file":"Kelas 470-479.pdf","page":2,"raw_title":"473.1 Kamus Khusus dalam Bahasa Latin Klasik"}]'::jsonb,
            2,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '473.2 - 473.9'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '473.2 - 473.9',
            'Kamus Dua Bahasa dengan Definisi dalam Bahasa Latin',
            NULL,
            '473.2 - 473.9 Kamus Dua Bahasa dengan Definisi dalam Bahasa Latin',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '473' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'number_range',
            'verified',
            'pending',
            TRUE,
            FALSE,
            '[{"type":"group_header","text":"Bahasa Latin dan Bahasa-bahasa Italic Latin"},{"type":"note","text":"Tambahkan pada nomor dasar 473 notasi 2 - 9 dari Tabel 6 ."},{"type":"example","text":"Contoh: kamus bahasa Latin - Jerman 473.31, kamus bahasa Latin - Inggris 473.21."},{"type":"example","text":"Contoh: kamus bahasa Latin - Indonesia 473.99221 atau nomor opsional 473.1."}]'::jsonb,
            '[{"file":"Kelas 470-479.pdf","page":2,"raw_title":"473.2 - 473.9 Kamus Dua Bahasa dengan Definisi dalam Bahasa Latin"}]'::jsonb,
            2,
            'Tambahkan pada nomor dasar 473 notasi 2 - 9 dari Tabel 6 .
Contoh: kamus bahasa Latin - Jerman 473.31, kamus bahasa Latin - Inggris 473.21.
Contoh: kamus bahasa Latin - Indonesia 473.99221 atau nomor opsional 473.1.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '473.028'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '473.028',
            'Leksikografi dalam Bahasa Latin Klasik',
            NULL,
            '473.028 Leksikografi dalam Bahasa Latin Klasik',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '473' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Bahasa Latin dan Bahasa-bahasa Italic Latin"}]'::jsonb,
            '[{"file":"Kelas 470-479.pdf","page":2,"raw_title":"473.028 Leksikografi dalam Bahasa Latin Klasik"}]'::jsonb,
            2,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '475.5'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '475.5',
            'Kata Benda, Kata Ganti, Kata Sifat, Kata Sandang dalam Bahasa Latin Klasik',
            NULL,
            '475.5 Kata Benda, Kata Ganti, Kata Sifat, Kata Sandang dalam Bahasa Latin Klasik',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '475' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Bahasa Latin dan Bahasa-bahasa Italic Latin"}]'::jsonb,
            '[{"file":"Kelas 470-479.pdf","page":3,"raw_title":"475.5 Kata Benda, Kata Ganti, Kata Sifat, Kata Sandang dalam Bahasa Latin Klasik"}]'::jsonb,
            3,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '475.6'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '475.6',
            'Kata Kerja dalam Bahasa Latin Klasik',
            NULL,
            '475.6 Kata Kerja dalam Bahasa Latin Klasik',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '475' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Bahasa Latin dan Bahasa-bahasa Italic Latin"}]'::jsonb,
            '[{"file":"Kelas 470-479.pdf","page":3,"raw_title":"475.6 Kata Kerja dalam Bahasa Latin Klasik"}]'::jsonb,
            3,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '475.9'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '475.9',
            'Morfologi dalam Bahasa Latin Klasik',
            NULL,
            '475.9 Morfologi dalam Bahasa Latin Klasik',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '475' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Bahasa Latin dan Bahasa-bahasa Italic Latin"}]'::jsonb,
            '[{"file":"Kelas 470-479.pdf","page":3,"raw_title":"475.9 Morfologi dalam Bahasa Latin Klasik"}]'::jsonb,
            3,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '475.76'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '475.76',
            'Kata Keterangan dalam Bahasa Latin Klasik',
            NULL,
            '475.76 Kata Keterangan dalam Bahasa Latin Klasik',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '475' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Bahasa Latin dan Bahasa-bahasa Italic Latin"}]'::jsonb,
            '[{"file":"Kelas 470-479.pdf","page":3,"raw_title":"475.76 Kata Keterangan dalam Bahasa Latin Klasik"}]'::jsonb,
            3,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '478.02'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '478.02',
            'Penerjemahan ke dalam Bahasa Latin Klasik',
            NULL,
            '478.02 Penerjemahan ke dalam Bahasa Latin Klasik',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '478' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Bahasa Latin dan Bahasa-bahasa Italic Latin"},{"type":"note","text":"Penafsiran ke dalam bahasa Latin Klasik masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 470-479.pdf","page":4,"raw_title":"478.02 Penerjemahan ke dalam Bahasa Latin Klasik"}]'::jsonb,
            4,
            'Penafsiran ke dalam bahasa Latin Klasik masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '478.4'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '478.4',
            'Kemampuan Membaca dalam Bahasa Latin Klasik',
            NULL,
            '478.4 Kemampuan Membaca dalam Bahasa Latin Klasik',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '478' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Bahasa Latin dan Bahasa-bahasa Italic Latin"},{"type":"note","text":"Bahasa-bahasa Italic Lainnya"}]'::jsonb,
            '[{"file":"Kelas 470-479.pdf","page":4,"raw_title":"478.4 Kemampuan Membaca dalam Bahasa Latin Klasik"}]'::jsonb,
            4,
            'Bahasa-bahasa Italic Lainnya'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '480.14'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '480.14',
            'Semiotik dalam Bahasa Yunani, Kosakata dalam Bahasa Yunani',
            NULL,
            '480.14 Semiotik dalam Bahasa Yunani, Kosakata dalam Bahasa Yunani',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '480.1' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Bahasa Yunani Klasik dan Bahasa-bahasa Helenik"}]'::jsonb,
            '[{"file":"Kelas 480-489.pdf","page":1,"raw_title":"480.14 Semiotik dalam Bahasa Yunani, Kosakata dalam Bahasa Yunani"}]'::jsonb,
            1,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '480.72'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '480.72',
            'Riset Penelitian Bahasa Yunani',
            NULL,
            '480.72 Riset Penelitian Bahasa Yunani',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '480.7' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Bahasa Yunani Klasik dan Bahasa-bahasa Helenik"},{"type":"note","text":"Sistem Penulisan Bahasa Yunani Klasik"}]'::jsonb,
            '[{"file":"Kelas 480-489.pdf","page":1,"raw_title":"480.72 Riset Penelitian Bahasa Yunani"}]'::jsonb,
            1,
            'Sistem Penulisan Bahasa Yunani Klasik'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '481.5'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '481.5',
            'Fonologi dan Fonetik dalam Bahasa Yunani Klasik',
            NULL,
            '481.5 Fonologi dan Fonetik dalam Bahasa Yunani Klasik',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '481' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Bahasa Yunani Klasik dan Bahasa-bahasa Helenik"}]'::jsonb,
            '[{"file":"Kelas 480-489.pdf","page":2,"raw_title":"481.5 Fonologi dan Fonetik dalam Bahasa Yunani Klasik"}]'::jsonb,
            2,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '483.1'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '483.1',
            'Kamus Khusus dalam Bahasa Yunani Klasik',
            NULL,
            '483.1 Kamus Khusus dalam Bahasa Yunani Klasik',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '483' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Bahasa Yunani Klasik dan Bahasa-bahasa Helenik"}]'::jsonb,
            '[{"file":"Kelas 480-489.pdf","page":2,"raw_title":"483.1 Kamus Khusus dalam Bahasa Yunani Klasik"}]'::jsonb,
            2,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '483.2 - 483.9'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '483.2 - 483.9',
            'Kamus Dua Bahasa dengan Definisi dalam Bahasa Yunani',
            NULL,
            '483.2 - 483.9 Kamus Dua Bahasa dengan Definisi dalam Bahasa Yunani',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '483' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'number_range',
            'verified',
            'pending',
            TRUE,
            FALSE,
            '[{"type":"group_header","text":"Bahasa Yunani Klasik dan Bahasa-bahasa Helenik"},{"type":"note","text":"Tambahkan pada nomor dasar 483 notasi 2 - 9 dari Tabel 6 ."},{"type":"example","text":"Contoh: kamus bahasa Yunani - Jerman 483.31, kamus bahasa Yunani - Inggris 483.21."},{"type":"example","text":"Contoh: kamus bahasa Yunani - Indonesia 483.99221 atau nomor opsional 483.1."}]'::jsonb,
            '[{"file":"Kelas 480-489.pdf","page":2,"raw_title":"483.2 - 483.9 Kamus Dua Bahasa dengan Definisi dalam Bahasa Yunani"}]'::jsonb,
            2,
            'Tambahkan pada nomor dasar 483 notasi 2 - 9 dari Tabel 6 .
Contoh: kamus bahasa Yunani - Jerman 483.31, kamus bahasa Yunani - Inggris 483.21.
Contoh: kamus bahasa Yunani - Indonesia 483.99221 atau nomor opsional 483.1.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '483.028'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '483.028',
            'Leksikografi dalam Bahasa Yunani Klasik',
            NULL,
            '483.028 Leksikografi dalam Bahasa Yunani Klasik',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '483' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Bahasa Yunani Klasik dan Bahasa-bahasa Helenik"}]'::jsonb,
            '[{"file":"Kelas 480-489.pdf","page":2,"raw_title":"483.028 Leksikografi dalam Bahasa Yunani Klasik"}]'::jsonb,
            2,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '485.5'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '485.5',
            'Kata Benda, Kata Ganti, Kata Sifat, Kata Sandang dalam Bahasa Yunani Klasik',
            NULL,
            '485.5 Kata Benda, Kata Ganti, Kata Sifat, Kata Sandang dalam Bahasa Yunani Klasik',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '485' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Bahasa Yunani Klasik dan Bahasa-bahasa Helenik"}]'::jsonb,
            '[{"file":"Kelas 480-489.pdf","page":3,"raw_title":"485.5 Kata Benda, Kata Ganti, Kata Sifat, Kata Sandang dalam Bahasa Yunani Klasik"}]'::jsonb,
            3,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '485.6'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '485.6',
            'Kata Kerja dalam Bahasa Yunani Klasik',
            NULL,
            '485.6 Kata Kerja dalam Bahasa Yunani Klasik',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '485' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Bahasa Yunani Klasik dan Bahasa-bahasa Helenik"}]'::jsonb,
            '[{"file":"Kelas 480-489.pdf","page":3,"raw_title":"485.6 Kata Kerja dalam Bahasa Yunani Klasik"}]'::jsonb,
            3,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '485.9'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '485.9',
            'Morfologi dalam Bahasa Yunani Klasik',
            NULL,
            '485.9 Morfologi dalam Bahasa Yunani Klasik',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '485' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Bahasa Yunani Klasik dan Bahasa-bahasa Helenik"}]'::jsonb,
            '[{"file":"Kelas 480-489.pdf","page":3,"raw_title":"485.9 Morfologi dalam Bahasa Yunani Klasik"}]'::jsonb,
            3,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '485.76'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '485.76',
            'Kata Keterangan dalam Bahasa Yunani Klasik',
            NULL,
            '485.76 Kata Keterangan dalam Bahasa Yunani Klasik',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '485' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Bahasa Yunani Klasik dan Bahasa-bahasa Helenik"}]'::jsonb,
            '[{"file":"Kelas 480-489.pdf","page":3,"raw_title":"485.76 Kata Keterangan dalam Bahasa Yunani Klasik"}]'::jsonb,
            3,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '488.02'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '488.02',
            'Penerjemahan ke dalam Bahasa Yunani Klasik',
            NULL,
            '488.02 Penerjemahan ke dalam Bahasa Yunani Klasik',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '488' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Bahasa Yunani Klasik dan Bahasa-bahasa Helenik"},{"type":"note","text":"Penafsiran ke dalam bahasa Yunani Klasik masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 480-489.pdf","page":4,"raw_title":"488.02 Penerjemahan ke dalam Bahasa Yunani Klasik"}]'::jsonb,
            4,
            'Penafsiran ke dalam bahasa Yunani Klasik masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '488.4'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '488.4',
            'Kemampuan Membaca dalam Bahasa Yunani Klasik',
            NULL,
            '488.4 Kemampuan Membaca dalam Bahasa Yunani Klasik',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '488' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Bahasa Yunani Klasik dan Bahasa-bahasa Helenik"},{"type":"note","text":"Bahasa-bahasa Helenik Lainnya"}]'::jsonb,
            '[{"file":"Kelas 480-489.pdf","page":4,"raw_title":"488.4 Kemampuan Membaca dalam Bahasa Yunani Klasik"}]'::jsonb,
            4,
            'Bahasa-bahasa Helenik Lainnya'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '460.143'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '460.143',
            'Semantik dalam Bahasa Spanyol',
            NULL,
            '460.143 Semantik dalam Bahasa Spanyol',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '460.14' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Bahasa Spanyol, Bahasa Portugis, Bahasa Galisia"}]'::jsonb,
            '[{"file":"Kelas 460-469.pdf","page":1,"raw_title":"460.143 Semantik dalam Bahasa Spanyol"}]'::jsonb,
            1,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '460.145'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '460.145',
            'Pragmatik dalam Bahasa Spanyol',
            NULL,
            '460.145 Pragmatik dalam Bahasa Spanyol',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '460.14' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Bahasa Spanyol, Bahasa Portugis, Bahasa Galisia"}]'::jsonb,
            '[{"file":"Kelas 460-469.pdf","page":1,"raw_title":"460.145 Pragmatik dalam Bahasa Spanyol"}]'::jsonb,
            1,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '461.52'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '461.52',
            'Ortografi dan Sistem Ejaan dalam Bahasa Spanyol Baku; Pengejaan, Pelafalan, Pengucapan dalam Bahasa Spanyol',
            NULL,
            '461.52 Ortografi dan Sistem Ejaan dalam Bahasa Spanyol Baku; Pengejaan, Pelafalan, Pengucapan dalam Bahasa Spanyol',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '461.5' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Bahasa Spanyol, Bahasa Portugis, Bahasa Galisia"},{"type":"note","text":"Baku"},{"type":"note","text":"Ejaan, lafal, ucapan dalam bahasa Spanyol baku masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 460-469.pdf","page":2,"raw_title":"461.52 Ortografi dan Sistem Ejaan dalam Bahasa Spanyol Baku; Pengejaan, Pelafalan, Pengucapan dalam Bahasa Spanyol"}]'::jsonb,
            2,
            'Baku
Ejaan, lafal, ucapan dalam bahasa Spanyol baku masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '463.17'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '463.17',
            'Kamus Bergambar dalam Bahasa Spanyol Baku',
            NULL,
            '463.17 Kamus Bergambar dalam Bahasa Spanyol Baku',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '463.1' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Bahasa Spanyol, Bahasa Portugis, Bahasa Galisia"}]'::jsonb,
            '[{"file":"Kelas 460-469.pdf","page":2,"raw_title":"463.17 Kamus Bergambar dalam Bahasa Spanyol Baku"}]'::jsonb,
            2,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '469.014'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '469.014',
            'Semiotik dalam Bahasa Portugis, Kosakata dalam Bahasa Portugis',
            NULL,
            '469.014 Semiotik dalam Bahasa Portugis, Kosakata dalam Bahasa Portugis',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '469.01' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Bahasa Spanyol, Bahasa Portugis, Bahasa Galisia"}]'::jsonb,
            '[{"file":"Kelas 460-469.pdf","page":5,"raw_title":"469.014 Semiotik dalam Bahasa Portugis, Kosakata dalam Bahasa Portugis"}]'::jsonb,
            5,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '469.15'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '469.15',
            'Fonologi dan Fonetik dalam Bahasa Portugis Baku, Pelafalan dan Lafal dalam Bahasa Portugis Baku',
            NULL,
            '469.15 Fonologi dan Fonetik dalam Bahasa Portugis Baku, Pelafalan dan Lafal dalam Bahasa Portugis Baku',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '469.1' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Bahasa Spanyol, Bahasa Portugis, Bahasa Galisia"}]'::jsonb,
            '[{"file":"Kelas 460-469.pdf","page":5,"raw_title":"469.15 Fonologi dan Fonetik dalam Bahasa Portugis Baku, Pelafalan dan Lafal dalam Bahasa Portugis Baku"}]'::jsonb,
            5,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '469.31'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '469.31',
            'Kamus Khusus dalam Bahasa Portugis Baku',
            NULL,
            '469.31 Kamus Khusus dalam Bahasa Portugis Baku',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '469.3' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Bahasa Spanyol, Bahasa Portugis, Bahasa Galisia"}]'::jsonb,
            '[{"file":"Kelas 460-469.pdf","page":6,"raw_title":"469.31 Kamus Khusus dalam Bahasa Portugis Baku"}]'::jsonb,
            6,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '469.55'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '469.55',
            'Kata Benda, Kata Ganti, Kata Sifat, Kata Sandang dalam Bahasa Portugis Baku',
            NULL,
            '469.55 Kata Benda, Kata Ganti, Kata Sifat, Kata Sandang dalam Bahasa Portugis Baku',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '469.5' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Bahasa Spanyol, Bahasa Portugis, Bahasa Galisia"}]'::jsonb,
            '[{"file":"Kelas 460-469.pdf","page":6,"raw_title":"469.55 Kata Benda, Kata Ganti, Kata Sifat, Kata Sandang dalam Bahasa Portugis Baku"}]'::jsonb,
            6,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '469.56'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '469.56',
            'Kata Kerja dalam Bahasa Portugis Baku',
            NULL,
            '469.56 Kata Kerja dalam Bahasa Portugis Baku',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '469.5' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Bahasa Spanyol, Bahasa Portugis, Bahasa Galisia"}]'::jsonb,
            '[{"file":"Kelas 460-469.pdf","page":6,"raw_title":"469.56 Kata Kerja dalam Bahasa Portugis Baku"}]'::jsonb,
            6,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '469.59'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '469.59',
            'Morfologi dalam Bahasa Portugis Baku',
            NULL,
            '469.59 Morfologi dalam Bahasa Portugis Baku',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '469.5' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Bahasa Spanyol, Bahasa Portugis, Bahasa Galisia"}]'::jsonb,
            '[{"file":"Kelas 460-469.pdf","page":7,"raw_title":"469.59 Morfologi dalam Bahasa Portugis Baku"}]'::jsonb,
            7,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '469.072'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '469.072',
            'Riset Penelitian Bahasa Portugis',
            NULL,
            '469.072 Riset Penelitian Bahasa Portugis',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '469.07' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Bahasa Spanyol, Bahasa Portugis, Bahasa Galisia"},{"type":"note","text":"Sistem Penulisan Bahasa Portugis"}]'::jsonb,
            '[{"file":"Kelas 460-469.pdf","page":5,"raw_title":"469.072 Riset Penelitian Bahasa Portugis"}]'::jsonb,
            5,
            'Sistem Penulisan Bahasa Portugis'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '469.79'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '469.79',
            'Dialek Bahasa Portugis Berdasarkan Letak Geografis',
            NULL,
            '469.79 Dialek Bahasa Portugis Berdasarkan Letak Geografis',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '469.7' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Bahasa Spanyol, Bahasa Portugis, Bahasa Galisia"},{"type":"note","text":"Bahasa Pidgin Portugis, bahasa Kreol Portugis masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 460-469.pdf","page":7,"raw_title":"469.79 Dialek Bahasa Portugis Berdasarkan Letak Geografis"}]'::jsonb,
            7,
            'Bahasa Pidgin Portugis, bahasa Kreol Portugis masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '469.84'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '469.84',
            'Kemampuan Membaca dalam Bahasa Portugis',
            NULL,
            '469.84 Kemampuan Membaca dalam Bahasa Portugis',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '469.8' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Bahasa Spanyol, Bahasa Portugis, Bahasa Galisia"},{"type":"note","text":"Bahasa Galisia, Bahasa Gallega"}]'::jsonb,
            '[{"file":"Kelas 460-469.pdf","page":8,"raw_title":"469.84 Kemampuan Membaca dalam Bahasa Portugis"}]'::jsonb,
            8,
            'Bahasa Galisia, Bahasa Gallega'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '469.0143'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '469.0143',
            'Semantik dalam Bahasa Portugis',
            NULL,
            '469.0143 Semantik dalam Bahasa Portugis',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '469.014' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Bahasa Spanyol, Bahasa Portugis, Bahasa Galisia"}]'::jsonb,
            '[{"file":"Kelas 460-469.pdf","page":5,"raw_title":"469.0143 Semantik dalam Bahasa Portugis"}]'::jsonb,
            5,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '469.0145'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '469.0145',
            'Pragmatik dalam Bahasa Portugis',
            NULL,
            '469.0145 Pragmatik dalam Bahasa Portugis',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '469.014' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Bahasa Spanyol, Bahasa Portugis, Bahasa Galisia"}]'::jsonb,
            '[{"file":"Kelas 460-469.pdf","page":5,"raw_title":"469.0145 Pragmatik dalam Bahasa Portugis"}]'::jsonb,
            5,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '469.152'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '469.152',
            'Ortografi dan Sistem Ejaan dalam Bahasa Portugis Baku; Pengejaan, Pelafalan, Pengucapan dalam Bahasa Portugis',
            NULL,
            '469.152 Ortografi dan Sistem Ejaan dalam Bahasa Portugis Baku; Pengejaan, Pelafalan, Pengucapan dalam Bahasa Portugis',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '469.15' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Bahasa Spanyol, Bahasa Portugis, Bahasa Galisia"},{"type":"note","text":"Baku"},{"type":"note","text":"Ejaan, lafal, ucapan dalam bahasa Portugis baku masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 460-469.pdf","page":5,"raw_title":"469.152 Ortografi dan Sistem Ejaan dalam Bahasa Portugis Baku; Pengejaan, Pelafalan, Pengucapan dalam Bahasa Portugis"}]'::jsonb,
            5,
            'Baku
Ejaan, lafal, ucapan dalam bahasa Portugis baku masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '469.317'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '469.317',
            'Kamus Bergambar dalam Bahasa Portugis Baku',
            NULL,
            '469.317 Kamus Bergambar dalam Bahasa Portugis Baku',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '469.31' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Bahasa Spanyol, Bahasa Portugis, Bahasa Galisia"}]'::jsonb,
            '[{"file":"Kelas 460-469.pdf","page":6,"raw_title":"469.317 Kamus Bergambar dalam Bahasa Portugis Baku"}]'::jsonb,
            6,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '469.576'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '469.576',
            'Kata Keterangan dalam Bahasa Portugis Baku',
            NULL,
            '469.576 Kata Keterangan dalam Bahasa Portugis Baku',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '469.5' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Bahasa Spanyol, Bahasa Portugis, Bahasa Galisia"}]'::jsonb,
            '[{"file":"Kelas 460-469.pdf","page":7,"raw_title":"469.576 Kata Keterangan dalam Bahasa Portugis Baku"}]'::jsonb,
            7,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '469.701'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '469.701',
            'Bahasa Portugis Kuno sampai Tahun 1100',
            NULL,
            '469.701 Bahasa Portugis Kuno sampai Tahun 1100',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '469.7' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Bahasa Spanyol, Bahasa Portugis, Bahasa Galisia"}]'::jsonb,
            '[{"file":"Kelas 460-469.pdf","page":7,"raw_title":"469.701 Bahasa Portugis Kuno sampai Tahun 1100"}]'::jsonb,
            7,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '469.794'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '469.794',
            'Dialek Bahasa Portugis di Eropa',
            NULL,
            '469.794 Dialek Bahasa Portugis di Eropa',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '469.79' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Bahasa Spanyol, Bahasa Portugis, Bahasa Galisia"},{"type":"note","text":"Tambahkan pada nomor dasar 469.794 dengan mengikuti angka 4 notasi 41 - 49 dari Tabel 2 ."},{"type":"example","text":"Contoh: bahasa Portugis dialek Portugal 469.79469 (bukan 469.794469)."}]'::jsonb,
            '[{"file":"Kelas 460-469.pdf","page":7,"raw_title":"469.794 Dialek Bahasa Portugis di Eropa"}]'::jsonb,
            7,
            'Tambahkan pada nomor dasar 469.794 dengan mengikuti angka 4 notasi 41 - 49 dari Tabel 2 .
Contoh: bahasa Portugis dialek Portugal 469.79469 (bukan 469.794469).'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '469.798'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '469.798',
            'Dialek Bahasa Portugis di Amerika Selatan',
            NULL,
            '469.798 Dialek Bahasa Portugis di Amerika Selatan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '469.79' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Bahasa Spanyol, Bahasa Portugis, Bahasa Galisia"},{"type":"note","text":"Tambahkan pada nomor dasar 469.798 dengan mengikuti angka 8 notasi 81 - 89 dari Tabel 2 ."},{"type":"example","text":"Contoh: bahasa Portugis dialek Uruguay 469.79895 (bukan 469.798895)."}]'::jsonb,
            '[{"file":"Kelas 460-469.pdf","page":7,"raw_title":"469.798 Dialek Bahasa Portugis di Amerika Selatan"}]'::jsonb,
            7,
            'Tambahkan pada nomor dasar 469.798 dengan mengikuti angka 8 notasi 81 - 89 dari Tabel 2 .
Contoh: bahasa Portugis dialek Uruguay 469.79895 (bukan 469.798895).'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '469.799'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '469.799',
            'Dialek Bahasa Portugis di Bagian Dunia Lainnya',
            NULL,
            '469.799 Dialek Bahasa Portugis di Bagian Dunia Lainnya',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '469.79' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Bahasa Spanyol, Bahasa Portugis, Bahasa Galisia"},{"type":"note","text":"Tambahkan pada nomor dasar 469.799 dengan mengikuti angka 9 notasi 93 - 98 dari Tabel 2 ."},{"type":"example","text":"Contoh: bahasa Portugis dialek Australia 469.7994 (bukan 469.79994)."},{"type":"note","text":"Pemakaian Bahasa Portugis Baku"}]'::jsonb,
            '[{"file":"Kelas 460-469.pdf","page":8,"raw_title":"469.799 Dialek Bahasa Portugis di Bagian Dunia Lainnya"}]'::jsonb,
            8,
            'Tambahkan pada nomor dasar 469.799 dengan mengikuti angka 9 notasi 93 - 98 dari Tabel 2 .
Contoh: bahasa Portugis dialek Australia 469.7994 (bukan 469.79994).
Pemakaian Bahasa Portugis Baku'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '469.802'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '469.802',
            'Penerjemahan ke dalam Bahasa Portugis Baku',
            NULL,
            '469.802 Penerjemahan ke dalam Bahasa Portugis Baku',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '469.8' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Bahasa Spanyol, Bahasa Portugis, Bahasa Galisia"},{"type":"note","text":"Penafsiran ke dalam bahasa Portugis baku masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 460-469.pdf","page":8,"raw_title":"469.802 Penerjemahan ke dalam Bahasa Portugis Baku"}]'::jsonb,
            8,
            'Penafsiran ke dalam bahasa Portugis baku masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '469.3028'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '469.3028',
            'Leksikografi dalam Bahasa Portugis Baku',
            NULL,
            '469.3028 Leksikografi dalam Bahasa Portugis Baku',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '469.3' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Bahasa Spanyol, Bahasa Portugis, Bahasa Galisia"}]'::jsonb,
            '[{"file":"Kelas 460-469.pdf","page":6,"raw_title":"469.3028 Leksikografi dalam Bahasa Portugis Baku"}]'::jsonb,
            6,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '470.143'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '470.143',
            'Semantik dalam Bahasa Latin',
            NULL,
            '470.143 Semantik dalam Bahasa Latin',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '470.14' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Bahasa Latin dan Bahasa-bahasa Italic Latin"}]'::jsonb,
            '[{"file":"Kelas 470-479.pdf","page":1,"raw_title":"470.143 Semantik dalam Bahasa Latin"}]'::jsonb,
            1,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '470.145'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '470.145',
            'Pragmatik dalam Bahasa Latin',
            NULL,
            '470.145 Pragmatik dalam Bahasa Latin',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '470.14' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Bahasa Latin dan Bahasa-bahasa Italic Latin"}]'::jsonb,
            '[{"file":"Kelas 470-479.pdf","page":1,"raw_title":"470.145 Pragmatik dalam Bahasa Latin"}]'::jsonb,
            1,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '471.52'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '471.52',
            'Ortografi dan Sistem Ejaan dalam Bahasa Latin Klasik; Pengejaan, Pelafalan, Pengucapan dalam Bahasa Latin Klasik',
            NULL,
            '471.52 Ortografi dan Sistem Ejaan dalam Bahasa Latin Klasik; Pengejaan, Pelafalan, Pengucapan dalam Bahasa Latin Klasik',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '471.5' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Bahasa Latin dan Bahasa-bahasa Italic Latin"},{"type":"note","text":"Ejaan, lafal, ucapan dalam bahasa Latin Klasik masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 470-479.pdf","page":2,"raw_title":"471.52 Ortografi dan Sistem Ejaan dalam Bahasa Latin Klasik; Pengejaan, Pelafalan, Pengucapan dalam Bahasa Latin Klasik"}]'::jsonb,
            2,
            'Ejaan, lafal, ucapan dalam bahasa Latin Klasik masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '473.17'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '473.17',
            'Kamus Bergambar dalam Bahasa Latin Klasik',
            NULL,
            '473.17 Kamus Bergambar dalam Bahasa Latin Klasik',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '473.1' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Bahasa Latin dan Bahasa-bahasa Italic Latin"}]'::jsonb,
            '[{"file":"Kelas 470-479.pdf","page":2,"raw_title":"473.17 Kamus Bergambar dalam Bahasa Latin Klasik"}]'::jsonb,
            2,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '480.143'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '480.143',
            'Semantik dalam Bahasa Yunani',
            NULL,
            '480.143 Semantik dalam Bahasa Yunani',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '480.14' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Bahasa Yunani Klasik dan Bahasa-bahasa Helenik"}]'::jsonb,
            '[{"file":"Kelas 480-489.pdf","page":1,"raw_title":"480.143 Semantik dalam Bahasa Yunani"}]'::jsonb,
            1,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '480.145'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '480.145',
            'Pragmatik dalam Bahasa Yunani',
            NULL,
            '480.145 Pragmatik dalam Bahasa Yunani',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '480.14' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Bahasa Yunani Klasik dan Bahasa-bahasa Helenik"}]'::jsonb,
            '[{"file":"Kelas 480-489.pdf","page":1,"raw_title":"480.145 Pragmatik dalam Bahasa Yunani"}]'::jsonb,
            1,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '481.52'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '481.52',
            'Ortografi dan Sistem Ejaan dalam Bahasa Yunani Klasik; Pengejaan, Pelafalan, Pengucapan dalam Bahasa Yunani',
            NULL,
            '481.52 Ortografi dan Sistem Ejaan dalam Bahasa Yunani Klasik; Pengejaan, Pelafalan, Pengucapan dalam Bahasa Yunani',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '481.5' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Bahasa Yunani Klasik dan Bahasa-bahasa Helenik"},{"type":"note","text":"Klasik"},{"type":"note","text":"Ejaan, lafal, ucapan dalam bahasa Yunani Klasik masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 480-489.pdf","page":2,"raw_title":"481.52 Ortografi dan Sistem Ejaan dalam Bahasa Yunani Klasik; Pengejaan, Pelafalan, Pengucapan dalam Bahasa Yunani"}]'::jsonb,
            2,
            'Klasik
Ejaan, lafal, ucapan dalam bahasa Yunani Klasik masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '483.17'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '483.17',
            'Kamus Bergambar dalam Bahasa Yunani Klasik',
            NULL,
            '483.17 Kamus Bergambar dalam Bahasa Yunani Klasik',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '483.1' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Bahasa Yunani Klasik dan Bahasa-bahasa Helenik"}]'::jsonb,
            '[{"file":"Kelas 480-489.pdf","page":2,"raw_title":"483.17 Kamus Bergambar dalam Bahasa Yunani Klasik"}]'::jsonb,
            2,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    RAISE NOTICE 'DDC 460–489 (Bahasa Spanyol, Portugis, Latin, Yunani & Helenik) Selesai: % baru dimasukkan, % dilewati.', v_inserted_count, v_skipped_count;
END $$;
