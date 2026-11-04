-- ====================================================================
-- Maktabah Elektronik — DDC 530–539 (Fisika) (Bagian 03 dari 09)
-- Total Entri: 190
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
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '530'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '530',
            'Fisika',
            NULL,
            '530 Fisika',
            2,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '500' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Fisika"},{"type":"note","text":"Zat, materi, antimateri, fisika klasik masuk ke kelas ini."},{"type":"note","text":"Begitu juga karya komprehensif tentang mekanika klasik dan mekanika kuantum."},{"type":"exclusion_note","text":"Jangan digunakan untuk fisika kuantum; kelaskan di 539."},{"type":"exclusion_note","text":"Jangan digunakan untuk mekanika kuantum saja; kelaskan di 530.12."}]'::jsonb,
            '[{"file":"Kelas 530-539.pdf","page":1,"raw_title":"530 Fisika"}]'::jsonb,
            1,
            'Zat, materi, antimateri, fisika klasik masuk ke kelas ini.
Begitu juga karya komprehensif tentang mekanika klasik dan mekanika kuantum.
Jangan digunakan untuk fisika kuantum; kelaskan di 539.
Jangan digunakan untuk mekanika kuantum saja; kelaskan di 530.12.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '530.01'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '530.01',
            'Filsafat Fisika',
            NULL,
            '530.01 Filsafat Fisika',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '530' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Fisika"},{"type":"exclusion_note","text":"Jangan digunakan untuk teori fisika; kelaskan di 530.1."}]'::jsonb,
            '[{"file":"Kelas 530-539.pdf","page":1,"raw_title":"530.01 Filsafat Fisika"}]'::jsonb,
            1,
            'Jangan digunakan untuk teori fisika; kelaskan di 530.1.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '530.1'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '530.1',
            'Teori Fisika',
            NULL,
            '530.1 Teori Fisika',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '530' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Fisika"},{"type":"note","text":"Teori-teori fisika, teori elektromagnetik materi masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 530-539.pdf","page":2,"raw_title":"530.1 Teori Fisika"}]'::jsonb,
            2,
            'Teori-teori fisika, teori elektromagnetik materi masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '530.01 - 530.09'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '530.01 - 530.09',
            'Subdivisi Standar dari Fisika',
            NULL,
            '530.01 - 530.09 Subdivisi Standar dari Fisika',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '530' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'number_range',
            'verified',
            'pending',
            TRUE,
            FALSE,
            '[{"type":"group_header","text":"Fisika"}]'::jsonb,
            '[{"file":"Kelas 530-539.pdf","page":1,"raw_title":"530.01 - 530.09 Subdivisi Standar dari Fisika"}]'::jsonb,
            1,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '530.03'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '530.03',
            'Kamus Fisika, Ensiklopedia Fisika, Konkordans Fisika',
            NULL,
            '530.03 Kamus Fisika, Ensiklopedia Fisika, Konkordans Fisika',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '530' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Fisika"}]'::jsonb,
            '[{"file":"Kelas 530-539.pdf","page":1,"raw_title":"530.03 Kamus Fisika, Ensiklopedia Fisika, Konkordans Fisika"}]'::jsonb,
            1,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '530.4'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '530.4',
            'Keadaan Zat, Keadaan Materi',
            NULL,
            '530.4 Keadaan Zat, Keadaan Materi',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '530' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Fisika"},{"type":"note","text":"Mekanika kuantum dari keadaan materi spesifik masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 530-539.pdf","page":3,"raw_title":"530.4 Keadaan Zat, Keadaan Materi"}]'::jsonb,
            3,
            'Mekanika kuantum dari keadaan materi spesifik masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '530.05'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '530.05',
            'Terbitan Berseri Fisika, Terbitan Berkala Fisika',
            NULL,
            '530.05 Terbitan Berseri Fisika, Terbitan Berkala Fisika',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '530' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Fisika"},{"type":"note","text":"Majalah fisika, jurnal fisika, buletin fisika masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 530-539.pdf","page":1,"raw_title":"530.05 Terbitan Berseri Fisika, Terbitan Berkala Fisika"}]'::jsonb,
            1,
            'Majalah fisika, jurnal fisika, buletin fisika masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '530.06'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '530.06',
            'Organisasi dan Manajemen Fisika',
            NULL,
            '530.06 Organisasi dan Manajemen Fisika',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '530' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Fisika"}]'::jsonb,
            '[{"file":"Kelas 530-539.pdf","page":2,"raw_title":"530.06 Organisasi dan Manajemen Fisika"}]'::jsonb,
            2,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '530.07'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '530.07',
            'Pendidikan Fisika, Pelatihan Fisika',
            NULL,
            '530.07 Pendidikan Fisika, Pelatihan Fisika',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '530' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Fisika"}]'::jsonb,
            '[{"file":"Kelas 530-539.pdf","page":2,"raw_title":"530.07 Pendidikan Fisika, Pelatihan Fisika"}]'::jsonb,
            2,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '530.7'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '530.7',
            'Instrumentasi Fisika',
            NULL,
            '530.7 Instrumentasi Fisika',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '530' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Fisika"},{"type":"note","text":"Instrumentasi untuk pengukuran, pengawasan dan pencatatan tentang fisika."}]'::jsonb,
            '[{"file":"Kelas 530-539.pdf","page":4,"raw_title":"530.7 Instrumentasi Fisika"}]'::jsonb,
            4,
            'Instrumentasi untuk pengukuran, pengawasan dan pencatatan tentang fisika.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '530.8'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '530.8',
            'Satuan-satuan Fisika, Satuan Pengukuran Fisika',
            NULL,
            '530.8 Satuan-satuan Fisika, Satuan Pengukuran Fisika',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '530' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Fisika"},{"type":"note","text":"Karya interdisipliner tentang pengukuran dan satuan masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 530-539.pdf","page":4,"raw_title":"530.8 Satuan-satuan Fisika, Satuan Pengukuran Fisika"}]'::jsonb,
            4,
            'Karya interdisipliner tentang pengukuran dan satuan masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '530.09'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '530.09',
            'Sejarah Fisika, Lokasi Geografis Tertentu Fisika',
            NULL,
            '530.09 Sejarah Fisika, Lokasi Geografis Tertentu Fisika',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '530' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Fisika"},{"type":"note","text":"Tambahkan notasi dari Tabel 2 atau Tabel 2 Perluasan Wilayah Indonesia apabila diperlukan."},{"type":"example","text":"Contoh: fisika di Indonesia 530.09598, sejarah fisika di Indonesia 530.09598."}]'::jsonb,
            '[{"file":"Kelas 530-539.pdf","page":2,"raw_title":"530.09 Sejarah Fisika, Lokasi Geografis Tertentu Fisika"}]'::jsonb,
            2,
            'Tambahkan notasi dari Tabel 2 atau Tabel 2 Perluasan Wilayah Indonesia apabila diperlukan.
Contoh: fisika di Indonesia 530.09598, sejarah fisika di Indonesia 530.09598.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '530.025'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '530.025',
            'Direktori Fisika',
            NULL,
            '530.025 Direktori Fisika',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '530' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Fisika"}]'::jsonb,
            '[{"file":"Kelas 530-539.pdf","page":1,"raw_title":"530.025 Direktori Fisika"}]'::jsonb,
            1,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '530.0285'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '530.0285',
            'Pengolahan dan Analisa Data Fisika',
            NULL,
            '530.0285 Pengolahan dan Analisa Data Fisika',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '530' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Fisika"},{"type":"note","text":"Proses komputerisasi fisika masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 530-539.pdf","page":1,"raw_title":"530.0285 Pengolahan dan Analisa Data Fisika"}]'::jsonb,
            1,
            'Proses komputerisasi fisika masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '531'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '531',
            'Mekanika Klasik, Mekanika Solid, Mekanika Benda Padat',
            NULL,
            '531 Mekanika Klasik, Mekanika Solid, Mekanika Benda Padat',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '530' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Fisika"},{"type":"note","text":"Mekanika kontinuum, mekanika Newton masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 530-539.pdf","page":5,"raw_title":"531 Mekanika Klasik, Mekanika Solid, Mekanika Benda Padat"}]'::jsonb,
            5,
            'Mekanika kontinuum, mekanika Newton masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '532'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '532',
            'Mekanika Fluida, Mekanika Likuida, Mekanika Zat Cair',
            NULL,
            '532 Mekanika Fluida, Mekanika Likuida, Mekanika Zat Cair',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '530' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Fisika"},{"type":"note","text":"Hidraulik/hidraulika, hidromekanik/hidromekanika masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 530-539.pdf","page":7,"raw_title":"532 Mekanika Fluida, Mekanika Likuida, Mekanika Zat Cair"}]'::jsonb,
            7,
            'Hidraulik/hidraulika, hidromekanik/hidromekanika masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '533'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '533',
            'Pneumatik, Mekanika Gas',
            NULL,
            '533 Pneumatik, Mekanika Gas',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '530' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Fisika"}]'::jsonb,
            '[{"file":"Kelas 530-539.pdf","page":9,"raw_title":"533 Pneumatik, Mekanika Gas"}]'::jsonb,
            9,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '534'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '534',
            'Suara dan Getaran yang Berkaitan',
            NULL,
            '534 Suara dan Getaran yang Berkaitan',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '530' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Fisika"},{"type":"note","text":"Karya komprehensif tentang suara masuk ke kelas ini."},{"type":"note","text":"Begitu juga bunyi."}]'::jsonb,
            '[{"file":"Kelas 530-539.pdf","page":10,"raw_title":"534 Suara dan Getaran yang Berkaitan"}]'::jsonb,
            10,
            'Karya komprehensif tentang suara masuk ke kelas ini.
Begitu juga bunyi.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '535'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '535',
            'Cahaya dan Radiasi yang Berkaitan dengan Cahaya, Optik',
            NULL,
            '535 Cahaya dan Radiasi yang Berkaitan dengan Cahaya, Optik',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '530' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Fisika"},{"type":"note","text":"Cahaya dan radiasi yang berkaitan dengan cahaya, atau cahaya saja masuk ke kelas ini."},{"type":"note","text":"Karya komprehensif tentang optik masuk ke kelas ini."},{"type":"note","text":"Begitu juga sinar dan radiasi yang berkaitan dengan sinar."}]'::jsonb,
            '[{"file":"Kelas 530-539.pdf","page":11,"raw_title":"535 Cahaya dan Radiasi yang Berkaitan dengan Cahaya, Optik"}]'::jsonb,
            11,
            'Cahaya dan radiasi yang berkaitan dengan cahaya, atau cahaya saja masuk ke kelas ini.
Karya komprehensif tentang optik masuk ke kelas ini.
Begitu juga sinar dan radiasi yang berkaitan dengan sinar.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '536'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '536',
            'Panas, Kalor',
            NULL,
            '536 Panas, Kalor',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '530' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Fisika"},{"type":"note","text":"Karya komprehensif tentang panas, karya komprehensif tentang kalor masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 530-539.pdf","page":13,"raw_title":"536 Panas, Kalor"}]'::jsonb,
            13,
            'Karya komprehensif tentang panas, karya komprehensif tentang kalor masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '537'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '537',
            'Fisika Listrik, Elektromagnetisme',
            NULL,
            '537 Fisika Listrik, Elektromagnetisme',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '530' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Fisika"},{"type":"exclusion_note","text":"Jangan digunakan untuk teori elektromagnetik; kelaskan di 530.141."},{"type":"exclusion_note","text":"Jangan digunakan untuk elektrokimia; kelaskan di 541.37."}]'::jsonb,
            '[{"file":"Kelas 530-539.pdf","page":15,"raw_title":"537 Fisika Listrik, Elektromagnetisme"}]'::jsonb,
            15,
            'Jangan digunakan untuk teori elektromagnetik; kelaskan di 530.141.
Jangan digunakan untuk elektrokimia; kelaskan di 541.37.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '538'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '538',
            'Magnetisme',
            NULL,
            '538 Magnetisme',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '530' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Fisika"}]'::jsonb,
            '[{"file":"Kelas 530-539.pdf","page":16,"raw_title":"538 Magnetisme"}]'::jsonb,
            16,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '539'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '539',
            'Fisika Modern',
            NULL,
            '539 Fisika Modern',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '530' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Fisika"},{"type":"note","text":"Fisika kuantum masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 530-539.pdf","page":18,"raw_title":"539 Fisika Modern"}]'::jsonb,
            18,
            'Fisika kuantum masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '530.11'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '530.11',
            'Teori Relativitas',
            NULL,
            '530.11 Teori Relativitas',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '530.1' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Fisika"},{"type":"note","text":"Kekekalan energi, kekekalan massa-tenaga, kesetaraan massa-tenaga, ruang-waktu masuk ke kelas ini."},{"type":"note","text":"Begitu juga dimensi keempat."}]'::jsonb,
            '[{"file":"Kelas 530-539.pdf","page":2,"raw_title":"530.11 Teori Relativitas"}]'::jsonb,
            2,
            'Kekekalan energi, kekekalan massa-tenaga, kesetaraan massa-tenaga, ruang-waktu masuk ke kelas ini.
Begitu juga dimensi keempat.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '530.12'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '530.12',
            'Teori Mekanika Kuantum, Teori Kuantum',
            NULL,
            '530.12 Teori Mekanika Kuantum, Teori Kuantum',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '530.1' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Fisika"},{"type":"note","text":"Mekanika kuantum, kuantum mekanika, kuantum mekanik masuk ke kelas ini."},{"type":"note","text":"Begitu juga mekanika molekul, partikel molekular, partikel atom dan subatom."},{"type":"exclusion_note","text":"Jangan digunakan untuk fisika kuantum; kelaskan di 539."},{"type":"exclusion_note","text":"Jangan digunakan untuk fisika molekular; kelaskan di 539.6."}]'::jsonb,
            '[{"file":"Kelas 530-539.pdf","page":2,"raw_title":"530.12 Teori Mekanika Kuantum, Teori Kuantum"}]'::jsonb,
            2,
            'Mekanika kuantum, kuantum mekanika, kuantum mekanik masuk ke kelas ini.
Begitu juga mekanika molekul, partikel molekular, partikel atom dan subatom.
Jangan digunakan untuk fisika kuantum; kelaskan di 539.
Jangan digunakan untuk fisika molekular; kelaskan di 539.6.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '530.13'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '530.13',
            'Mekanika Statistikal',
            NULL,
            '530.13 Mekanika Statistikal',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '530.1' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Fisika"},{"type":"note","text":"Statistik Boltzmann, statistik kuantum masuk ke kelas ini."},{"type":"note","text":"Begitu juga teori perlokasi."}]'::jsonb,
            '[{"file":"Kelas 530-539.pdf","page":3,"raw_title":"530.13 Mekanika Statistikal"}]'::jsonb,
            3,
            'Statistik Boltzmann, statistik kuantum masuk ke kelas ini.
Begitu juga teori perlokasi.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '530.14'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '530.14',
            'Teori Medan dan Teori Gelombang',
            NULL,
            '530.14 Teori Medan dan Teori Gelombang',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '530.1' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Fisika"}]'::jsonb,
            '[{"file":"Kelas 530-539.pdf","page":3,"raw_title":"530.14 Teori Medan dan Teori Gelombang"}]'::jsonb,
            3,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '530.15'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '530.15',
            'Fisika Matematika, Fisika Matematik, Fisika Matematis',
            NULL,
            '530.15 Fisika Matematika, Fisika Matematik, Fisika Matematis',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '530.1' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Fisika"}]'::jsonb,
            '[{"file":"Kelas 530-539.pdf","page":3,"raw_title":"530.15 Fisika Matematika, Fisika Matematik, Fisika Matematis"}]'::jsonb,
            3,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '530.41'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '530.41',
            'Fisika Solid, Fisika Benda Padat, Fisika Zat Padat',
            NULL,
            '530.41 Fisika Solid, Fisika Benda Padat, Fisika Zat Padat',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '530.4' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Fisika"},{"type":"note","text":"Fisika materi terkondensasi masuk ke kelas ini."},{"type":"note","text":"Begitu juga fase transformasi materi antara benda padat padat dan gas."}]'::jsonb,
            '[{"file":"Kelas 530-539.pdf","page":3,"raw_title":"530.41 Fisika Solid, Fisika Benda Padat, Fisika Zat Padat"}]'::jsonb,
            3,
            'Fisika materi terkondensasi masuk ke kelas ini.
Begitu juga fase transformasi materi antara benda padat padat dan gas.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '530.42'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '530.42',
            'Fisika Fluida, Fisika Benda Cair, Fisika Zat Cair',
            NULL,
            '530.42 Fisika Fluida, Fisika Benda Cair, Fisika Zat Cair',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '530.4' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Fisika"},{"type":"note","text":"Titik kritis masuk ke kelas ini."},{"type":"note","text":"Begitu juga fase transformasi di antara materi benda cair dan benda padat."}]'::jsonb,
            '[{"file":"Kelas 530-539.pdf","page":3,"raw_title":"530.42 Fisika Fluida, Fisika Benda Cair, Fisika Zat Cair"}]'::jsonb,
            3,
            'Titik kritis masuk ke kelas ini.
Begitu juga fase transformasi di antara materi benda cair dan benda padat.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '530.43'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '530.43',
            'Fisika Benda Gas',
            NULL,
            '530.43 Fisika Benda Gas',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '530.4' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Fisika"}]'::jsonb,
            '[{"file":"Kelas 530-539.pdf","page":4,"raw_title":"530.43 Fisika Benda Gas"}]'::jsonb,
            4,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '530.44'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '530.44',
            'Fisika Plasma',
            NULL,
            '530.44 Fisika Plasma',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '530.4' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Fisika"},{"type":"note","text":"Karya interdisipliner tentang plasma masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 530-539.pdf","page":4,"raw_title":"530.44 Fisika Plasma"}]'::jsonb,
            4,
            'Karya interdisipliner tentang plasma masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '530.072'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '530.072',
            'Riset Penelitian Fisika',
            NULL,
            '530.072 Riset Penelitian Fisika',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '530.07' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Fisika"},{"type":"note","text":"Eksperimen fisika, percobaan fisika masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 530-539.pdf","page":2,"raw_title":"530.072 Riset Penelitian Fisika"}]'::jsonb,
            2,
            'Eksperimen fisika, percobaan fisika masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '530.81'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '530.81',
            'Unit dan Konstanta Fisika',
            NULL,
            '530.81 Unit dan Konstanta Fisika',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '530.8' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Fisika"},{"type":"note","text":"Karya interdisipliner tentang ukuran, dimensi fisika masuk ke kelas ini."},{"type":"note","text":"Begitu juga konversi antara tabel pengukuran, konversi ukuran dan berat."}]'::jsonb,
            '[{"file":"Kelas 530-539.pdf","page":4,"raw_title":"530.81 Unit dan Konstanta Fisika"}]'::jsonb,
            4,
            'Karya interdisipliner tentang ukuran, dimensi fisika masuk ke kelas ini.
Begitu juga konversi antara tabel pengukuran, konversi ukuran dan berat.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '530.092'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '530.092',
            'Fisikawan, Ahli Fisika',
            NULL,
            '530.092 Fisikawan, Ahli Fisika',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '530.09' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Fisika"},{"type":"note","text":"Nomor opsional: 925.3 biografi fisikawan, biografi ahli fisika."},{"type":"note","text":"Teori-teori Fisika"}]'::jsonb,
            '[{"file":"Kelas 530-539.pdf","page":2,"raw_title":"530.092 Fisikawan, Ahli Fisika"}]'::jsonb,
            2,
            'Nomor opsional: 925.3 biografi fisikawan, biografi ahli fisika.
Teori-teori Fisika'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '530.475'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '530.475',
            'Difusi',
            NULL,
            '530.475 Difusi',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '530.4' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Fisika"},{"type":"note","text":"Gerakan Brownian masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 530-539.pdf","page":4,"raw_title":"530.475 Difusi"}]'::jsonb,
            4,
            'Gerakan Brownian masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '531.2'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '531.2',
            'Statik Solid, Statika Benda Padat',
            NULL,
            '531.2 Statik Solid, Statika Benda Padat',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '531' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Fisika"}]'::jsonb,
            '[{"file":"Kelas 530-539.pdf","page":6,"raw_title":"531.2 Statik Solid, Statika Benda Padat"}]'::jsonb,
            6,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '531.3'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '531.3',
            'Dinamik Solid, Dinamika Benda Padat',
            NULL,
            '531.3 Dinamik Solid, Dinamika Benda Padat',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '531' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Fisika"},{"type":"note","text":"Kinematik solid, kinetik solid masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 530-539.pdf","page":6,"raw_title":"531.3 Dinamik Solid, Dinamika Benda Padat"}]'::jsonb,
            6,
            'Kinematik solid, kinetik solid masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '531.4'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '531.4',
            'Pergeseran dan Sifat Merekat Benda Padat',
            NULL,
            '531.4 Pergeseran dan Sifat Merekat Benda Padat',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '531' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Fisika"}]'::jsonb,
            '[{"file":"Kelas 530-539.pdf","page":6,"raw_title":"531.4 Pergeseran dan Sifat Merekat Benda Padat"}]'::jsonb,
            6,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '531.5'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '531.5',
            'Massa dan Gravitasi Benda Padat',
            NULL,
            '531.5 Massa dan Gravitasi Benda Padat',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '531' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Fisika"},{"type":"note","text":"Hukum benda jatuh masuk ke kelas ini."},{"type":"exclusion_note","text":"Jangan digunakan untuk gravitasi bumi; kelaskan di 526.7."}]'::jsonb,
            '[{"file":"Kelas 530-539.pdf","page":6,"raw_title":"531.5 Massa dan Gravitasi Benda Padat"}]'::jsonb,
            6,
            'Hukum benda jatuh masuk ke kelas ini.
Jangan digunakan untuk gravitasi bumi; kelaskan di 526.7.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '531.6'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '531.6',
            'Energi',
            NULL,
            '531.6 Energi',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '531' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Fisika"},{"type":"note","text":"Momentum, kuasa, konservasi energi, transformasi energi masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 530-539.pdf","page":7,"raw_title":"531.6 Energi"}]'::jsonb,
            7,
            'Momentum, kuasa, konservasi energi, transformasi energi masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '531.11'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '531.11',
            'Dinamik, Dinamika, Dinamis',
            NULL,
            '531.11 Dinamik, Dinamika, Dinamis',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '531' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Fisika"},{"type":"note","text":"Karya komprehensif tentang gerakan masuk ke kelas ini."},{"type":"note","text":"Begitu juga tekanan dinamika."}]'::jsonb,
            '[{"file":"Kelas 530-539.pdf","page":5,"raw_title":"531.11 Dinamik, Dinamika, Dinamis"}]'::jsonb,
            5,
            'Karya komprehensif tentang gerakan masuk ke kelas ini.
Begitu juga tekanan dinamika.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '531.12'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '531.12',
            'Statik, Statika, Statis',
            NULL,
            '531.12 Statik, Statika, Statis',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '531' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Fisika"},{"type":"note","text":"Statika grafis masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 530-539.pdf","page":5,"raw_title":"531.12 Statik, Statika, Statis"}]'::jsonb,
            5,
            'Statika grafis masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '531.14'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '531.14',
            'Massa dan Gravitasi, Gravitasi Bumi',
            NULL,
            '531.14 Massa dan Gravitasi, Gravitasi Bumi',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '531' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Fisika"},{"type":"note","text":"Karya komprehensif tentang massa dan gravitasi masuk ke kelas ini."},{"type":"note","text":"Begitu juga gaya tarik bumi dan gravitasi bumi."}]'::jsonb,
            '[{"file":"Kelas 530-539.pdf","page":5,"raw_title":"531.14 Massa dan Gravitasi, Gravitasi Bumi"}]'::jsonb,
            5,
            'Karya komprehensif tentang massa dan gravitasi masuk ke kelas ini.
Begitu juga gaya tarik bumi dan gravitasi bumi.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '531.16'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '531.16',
            'Partikel Mekanik',
            NULL,
            '531.16 Partikel Mekanik',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '531' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Fisika"},{"type":"note","text":"Mekanika partikel benda padat masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 530-539.pdf","page":5,"raw_title":"531.16 Partikel Mekanik"}]'::jsonb,
            5,
            'Mekanika partikel benda padat masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '532.001'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '532.001',
            'Filsafat dan Teori Mekanika Fluida',
            NULL,
            '532.001 Filsafat dan Teori Mekanika Fluida',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '532' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Fisika"}]'::jsonb,
            '[{"file":"Kelas 530-539.pdf","page":7,"raw_title":"532.001 Filsafat dan Teori Mekanika Fluida"}]'::jsonb,
            7,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '532.001 - 532.009'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '532.001 - 532.009',
            'Subdivisi Standar dari Mekanika Fluida',
            NULL,
            '532.001 - 532.009 Subdivisi Standar dari Mekanika Fluida',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '532' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'number_range',
            'verified',
            'pending',
            TRUE,
            FALSE,
            '[{"type":"group_header","text":"Fisika"}]'::jsonb,
            '[{"file":"Kelas 530-539.pdf","page":7,"raw_title":"532.001 - 532.009 Subdivisi Standar dari Mekanika Fluida"}]'::jsonb,
            7,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '532.02'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '532.02',
            'Statika Mekanika Fluida, Mekanika Fluida Statis',
            NULL,
            '532.02 Statika Mekanika Fluida, Mekanika Fluida Statis',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '532' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Fisika"},{"type":"note","text":"Daya apung mekanika fluida masuk ke kelas ini."},{"type":"exclusion_note","text":"Jangan digunakan untuk mekanika fluida; kelaskan di 532."}]'::jsonb,
            '[{"file":"Kelas 530-539.pdf","page":8,"raw_title":"532.02 Statika Mekanika Fluida, Mekanika Fluida Statis"}]'::jsonb,
            8,
            'Daya apung mekanika fluida masuk ke kelas ini.
Jangan digunakan untuk mekanika fluida; kelaskan di 532.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '532.2'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '532.2',
            'Hidrostatistik, Hidrostatika',
            NULL,
            '532.2 Hidrostatistik, Hidrostatika',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '532' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Fisika"},{"type":"note","text":"Statik likuida masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 530-539.pdf","page":8,"raw_title":"532.2 Hidrostatistik, Hidrostatika"}]'::jsonb,
            8,
            'Statik likuida masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '532.003'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '532.003',
            'Kamus Mekanika Fluida, Ensiklopedia Mekanika Fluida, Konkordans Mekanika Fluida',
            NULL,
            '532.003 Kamus Mekanika Fluida, Ensiklopedia Mekanika Fluida, Konkordans Mekanika Fluida',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '532' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Fisika"}]'::jsonb,
            '[{"file":"Kelas 530-539.pdf","page":7,"raw_title":"532.003 Kamus Mekanika Fluida, Ensiklopedia Mekanika Fluida, Konkordans Mekanika Fluida"}]'::jsonb,
            7,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '532.4'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '532.4',
            'Massa, Kepadatan dan Gravitasi Zat Cair',
            NULL,
            '532.4 Massa, Kepadatan dan Gravitasi Zat Cair',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '532' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Fisika"}]'::jsonb,
            '[{"file":"Kelas 530-539.pdf","page":9,"raw_title":"532.4 Massa, Kepadatan dan Gravitasi Zat Cair"}]'::jsonb,
            9,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '532.005'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '532.005',
            'Terbitan Berseri Mekanika Fluida, Terbitan Berkala Mekanika Fluida',
            NULL,
            '532.005 Terbitan Berseri Mekanika Fluida, Terbitan Berkala Mekanika Fluida',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '532' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Fisika"},{"type":"note","text":"Majalah mekanika fluida, jurnal mekanika fluida, buletin mekanika fluida masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 530-539.pdf","page":7,"raw_title":"532.005 Terbitan Berseri Mekanika Fluida, Terbitan Berkala Mekanika Fluida"}]'::jsonb,
            7,
            'Majalah mekanika fluida, jurnal mekanika fluida, buletin mekanika fluida masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '532.05'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '532.05',
            'Dinamika Mekanika Fluida, Mekanika Fluida Dinamis',
            NULL,
            '532.05 Dinamika Mekanika Fluida, Mekanika Fluida Dinamis',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '532' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Fisika"},{"type":"note","text":"Kinematik mekanika fluida, kinetik mekanika fluida masuk ke kelas ini."},{"type":"exclusion_note","text":"Jangan digunakan untuk mekanika fluida; kelaskan di 532."}]'::jsonb,
            '[{"file":"Kelas 530-539.pdf","page":8,"raw_title":"532.05 Dinamika Mekanika Fluida, Mekanika Fluida Dinamis"}]'::jsonb,
            8,
            'Kinematik mekanika fluida, kinetik mekanika fluida masuk ke kelas ini.
Jangan digunakan untuk mekanika fluida; kelaskan di 532.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '532.5'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '532.5',
            'Hidrodinamik, Hidrodinamika',
            NULL,
            '532.5 Hidrodinamik, Hidrodinamika',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '532' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Fisika"},{"type":"note","text":"Kinematik hidrodinamik, kinetik hidrodinamik masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 530-539.pdf","page":9,"raw_title":"532.5 Hidrodinamik, Hidrodinamika"}]'::jsonb,
            9,
            'Kinematik hidrodinamik, kinetik hidrodinamik masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '532.007'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '532.007',
            'Pendidikan Mekanika Fluida, Pelatihan Mekanika Fluida',
            NULL,
            '532.007 Pendidikan Mekanika Fluida, Pelatihan Mekanika Fluida',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '532' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Fisika"}]'::jsonb,
            '[{"file":"Kelas 530-539.pdf","page":8,"raw_title":"532.007 Pendidikan Mekanika Fluida, Pelatihan Mekanika Fluida"}]'::jsonb,
            8,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '532.009'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '532.009',
            'Sejarah Mekanika Fluida, Lokasi Geografis Tertentu Mekanika Fluida',
            NULL,
            '532.009 Sejarah Mekanika Fluida, Lokasi Geografis Tertentu Mekanika Fluida',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '532' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Fisika"},{"type":"note","text":"Tambahkan notasi dari Tabel 2 atau Tabel 2 Perluasan Wilayah Indonesia apabila diperlukan."},{"type":"example","text":"Contoh: mekanika fluida di Indonesia 532.009598, sejarah mekanika fluida di Indonesia 532.009598."},{"type":"note","text":"Statika Mekanika Fluida dan Dinamika Mekanika Fluida"}]'::jsonb,
            '[{"file":"Kelas 530-539.pdf","page":8,"raw_title":"532.009 Sejarah Mekanika Fluida, Lokasi Geografis Tertentu Mekanika Fluida"}]'::jsonb,
            8,
            'Tambahkan notasi dari Tabel 2 atau Tabel 2 Perluasan Wilayah Indonesia apabila diperlukan.
Contoh: mekanika fluida di Indonesia 532.009598, sejarah mekanika fluida di Indonesia 532.009598.
Statika Mekanika Fluida dan Dinamika Mekanika Fluida'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '532.0025'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '532.0025',
            'Direktori Mekanika Fluida',
            NULL,
            '532.0025 Direktori Mekanika Fluida',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '532' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Fisika"}]'::jsonb,
            '[{"file":"Kelas 530-539.pdf","page":7,"raw_title":"532.0025 Direktori Mekanika Fluida"}]'::jsonb,
            7,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '533.1'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '533.1',
            'Statika, Massa, Kepadatan dan Gravitasi Mekanika Gas',
            NULL,
            '533.1 Statika, Massa, Kepadatan dan Gravitasi Mekanika Gas',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '533' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Fisika"},{"type":"note","text":"Statik mekanika gas masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 530-539.pdf","page":9,"raw_title":"533.1 Statika, Massa, Kepadatan dan Gravitasi Mekanika Gas"}]'::jsonb,
            9,
            'Statik mekanika gas masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '533.2'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '533.2',
            'Dinamika Mekanika Gas',
            NULL,
            '533.2 Dinamika Mekanika Gas',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '533' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Fisika"},{"type":"note","text":"Kinematik mekanika gas, kinetik mekanika gas masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 530-539.pdf","page":9,"raw_title":"533.2 Dinamika Mekanika Gas"}]'::jsonb,
            9,
            'Kinematik mekanika gas, kinetik mekanika gas masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '533.5'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '533.5',
            'Vakum',
            NULL,
            '533.5 Vakum',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '533' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Fisika"},{"type":"note","text":"Ruang hampa udara masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 530-539.pdf","page":9,"raw_title":"533.5 Vakum"}]'::jsonb,
            9,
            'Ruang hampa udara masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '533.6'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '533.6',
            'Aeromekanik',
            NULL,
            '533.6 Aeromekanik',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '533' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Fisika"},{"type":"note","text":"Massa, kepadatan, gravitasi udara masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 530-539.pdf","page":10,"raw_title":"533.6 Aeromekanik"}]'::jsonb,
            10,
            'Massa, kepadatan, gravitasi udara masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '533.7'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '533.7',
            'Teori Kinetik Gas',
            NULL,
            '533.7 Teori Kinetik Gas',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '533' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Fisika"},{"type":"note","text":"Suara dan Getaran yang Berkaitan"}]'::jsonb,
            '[{"file":"Kelas 530-539.pdf","page":10,"raw_title":"533.7 Teori Kinetik Gas"}]'::jsonb,
            10,
            'Suara dan Getaran yang Berkaitan'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '534.1'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '534.1',
            'Pembangkit Suara, Pembangkit Bunyi',
            NULL,
            '534.1 Pembangkit Suara, Pembangkit Bunyi',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '534' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Fisika"}]'::jsonb,
            '[{"file":"Kelas 530-539.pdf","page":10,"raw_title":"534.1 Pembangkit Suara, Pembangkit Bunyi"}]'::jsonb,
            10,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '534.2'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '534.2',
            'Transmisi Suara, Transmisi Bunyi, Penyebaran Suara, Penyebaran Bunyi',
            NULL,
            '534.2 Transmisi Suara, Transmisi Bunyi, Penyebaran Suara, Penyebaran Bunyi',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '534' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Fisika"}]'::jsonb,
            '[{"file":"Kelas 530-539.pdf","page":10,"raw_title":"534.2 Transmisi Suara, Transmisi Bunyi, Penyebaran Suara, Penyebaran Bunyi"}]'::jsonb,
            10,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '534.3'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '534.3',
            'Karakteristik Suara, Sifat-sifat Suara, Karakteristik Bunyi, Sifat-sifat Bunyi',
            NULL,
            '534.3 Karakteristik Suara, Sifat-sifat Suara, Karakteristik Bunyi, Sifat-sifat Bunyi',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '534' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Fisika"},{"type":"note","text":"Efek Doppler masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 530-539.pdf","page":10,"raw_title":"534.3 Karakteristik Suara, Sifat-sifat Suara, Karakteristik Bunyi, Sifat-sifat Bunyi"}]'::jsonb,
            10,
            'Efek Doppler masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '534.5'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '534.5',
            'Getaran yang Berhubungan dengan Suara, Getaran Suara',
            NULL,
            '534.5 Getaran yang Berhubungan dengan Suara, Getaran Suara',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '534' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Fisika"},{"type":"note","text":"Getaran yang berhubungan dengan bunyi, getaran bunyi masuk ke kelas ini."},{"type":"note","text":"Begitu juga getaran yang tidak dapat didengan oleh telinga manusia."},{"type":"note","text":"Cahaya dan Radiasi yang Berkaitan"}]'::jsonb,
            '[{"file":"Kelas 530-539.pdf","page":11,"raw_title":"534.5 Getaran yang Berhubungan dengan Suara, Getaran Suara"}]'::jsonb,
            11,
            'Getaran yang berhubungan dengan bunyi, getaran bunyi masuk ke kelas ini.
Begitu juga getaran yang tidak dapat didengan oleh telinga manusia.
Cahaya dan Radiasi yang Berkaitan'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '535.1'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '535.1',
            'Teori tentang Cahaya, Teori tentang Sinar',
            NULL,
            '535.1 Teori tentang Cahaya, Teori tentang Sinar',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '535' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Fisika"},{"type":"note","text":"Teori cahaya mekanika gelombang, teori cahaya elektromagnetik, teori cahaya kuantum masuk ke kelas ini."},{"type":"note","text":"Begitu juga teori korpuskular."}]'::jsonb,
            '[{"file":"Kelas 530-539.pdf","page":11,"raw_title":"535.1 Teori tentang Cahaya, Teori tentang Sinar"}]'::jsonb,
            11,
            'Teori cahaya mekanika gelombang, teori cahaya elektromagnetik, teori cahaya kuantum masuk ke kelas ini.
Begitu juga teori korpuskular.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '535.2'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '535.2',
            'Fisika Optik',
            NULL,
            '535.2 Fisika Optik',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '535' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Fisika"}]'::jsonb,
            '[{"file":"Kelas 530-539.pdf","page":11,"raw_title":"535.2 Fisika Optik"}]'::jsonb,
            11,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '535.3'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '535.3',
            'Transmisi Cahaya, Emisi Cahaya',
            NULL,
            '535.3 Transmisi Cahaya, Emisi Cahaya',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '535' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Fisika"},{"type":"note","text":"Luminescene, flourescence, phosphorescence masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 530-539.pdf","page":12,"raw_title":"535.3 Transmisi Cahaya, Emisi Cahaya"}]'::jsonb,
            12,
            'Luminescene, flourescence, phosphorescence masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '535.4'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '535.4',
            'Penyebaran Cahaya',
            NULL,
            '535.4 Penyebaran Cahaya',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '535' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Fisika"},{"type":"note","text":"Bayangan masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 530-539.pdf","page":12,"raw_title":"535.4 Penyebaran Cahaya"}]'::jsonb,
            12,
            'Bayangan masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '535.5'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '535.5',
            'Berkas Sinar',
            NULL,
            '535.5 Berkas Sinar',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '535' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Fisika"}]'::jsonb,
            '[{"file":"Kelas 530-539.pdf","page":12,"raw_title":"535.5 Berkas Sinar"}]'::jsonb,
            12,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '535.6'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '535.6',
            'Warna',
            NULL,
            '535.6 Warna',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '535' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Fisika"},{"type":"note","text":"Karya komprehensif tentang warna masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 530-539.pdf","page":12,"raw_title":"535.6 Warna"}]'::jsonb,
            12,
            'Karya komprehensif tentang warna masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '535.8'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '535.8',
            'Perkembangan Khusus Cahaya',
            NULL,
            '535.8 Perkembangan Khusus Cahaya',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '535' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Fisika"}]'::jsonb,
            '[{"file":"Kelas 530-539.pdf","page":12,"raw_title":"535.8 Perkembangan Khusus Cahaya"}]'::jsonb,
            12,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '535.012'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '535.012',
            'Radiasi Inframerah, Radiasi Sinar Inframerah',
            NULL,
            '535.012 Radiasi Inframerah, Radiasi Sinar Inframerah',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '535' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Fisika"}]'::jsonb,
            '[{"file":"Kelas 530-539.pdf","page":11,"raw_title":"535.012 Radiasi Inframerah, Radiasi Sinar Inframerah"}]'::jsonb,
            11,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '535.014'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '535.014',
            'Radiasi Ultraviolet, Radiasi Sinar Ultraviolet',
            NULL,
            '535.014 Radiasi Ultraviolet, Radiasi Sinar Ultraviolet',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '535' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Fisika"}]'::jsonb,
            '[{"file":"Kelas 530-539.pdf","page":11,"raw_title":"535.014 Radiasi Ultraviolet, Radiasi Sinar Ultraviolet"}]'::jsonb,
            11,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '536.1'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '536.1',
            'Teori tentang Panas, Teori Kalor',
            NULL,
            '536.1 Teori tentang Panas, Teori Kalor',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '536' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Fisika"}]'::jsonb,
            '[{"file":"Kelas 530-539.pdf","page":13,"raw_title":"536.1 Teori tentang Panas, Teori Kalor"}]'::jsonb,
            13,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '536.2'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '536.2',
            'Transmisi Panas, Transmisi Kalor',
            NULL,
            '536.2 Transmisi Panas, Transmisi Kalor',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '536' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Fisika"}]'::jsonb,
            '[{"file":"Kelas 530-539.pdf","page":13,"raw_title":"536.2 Transmisi Panas, Transmisi Kalor"}]'::jsonb,
            13,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '536.3'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '536.3',
            'Radiasi Panas, Radiasi Kalor',
            NULL,
            '536.3 Radiasi Panas, Radiasi Kalor',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '536' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Fisika"}]'::jsonb,
            '[{"file":"Kelas 530-539.pdf","page":13,"raw_title":"536.3 Radiasi Panas, Radiasi Kalor"}]'::jsonb,
            13,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '536.4'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '536.4',
            'Pengaruh Panas pada Benda, Pengaruh Kalor pada Benda',
            NULL,
            '536.4 Pengaruh Panas pada Benda, Pengaruh Kalor pada Benda',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '536' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Fisika"},{"type":"note","text":"Efek yang ditimbulkan oleh panas/kalor yang dapat diamati dengan perangkat sederhana masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 530-539.pdf","page":13,"raw_title":"536.4 Pengaruh Panas pada Benda, Pengaruh Kalor pada Benda"}]'::jsonb,
            13,
            'Efek yang ditimbulkan oleh panas/kalor yang dapat diamati dengan perangkat sederhana masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '536.5'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '536.5',
            'Temperatur, Suhu',
            NULL,
            '536.5 Temperatur, Suhu',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '536' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Fisika"},{"type":"note","text":"Karya komprehensif tentang temperatur dan suhu masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 530-539.pdf","page":14,"raw_title":"536.5 Temperatur, Suhu"}]'::jsonb,
            14,
            'Karya komprehensif tentang temperatur dan suhu masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '536.6'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '536.6',
            'Kalorimetri, Kapasitas Panas, Kapasitas Kalor',
            NULL,
            '536.6 Kalorimetri, Kapasitas Panas, Kapasitas Kalor',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '536' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Fisika"}]'::jsonb,
            '[{"file":"Kelas 530-539.pdf","page":14,"raw_title":"536.6 Kalorimetri, Kapasitas Panas, Kapasitas Kalor"}]'::jsonb,
            14,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '536.7'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '536.7',
            'Termodinamik Fisika, Termodinamika Fisika',
            NULL,
            '536.7 Termodinamik Fisika, Termodinamika Fisika',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '536' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Fisika"}]'::jsonb,
            '[{"file":"Kelas 530-539.pdf","page":14,"raw_title":"536.7 Termodinamik Fisika, Termodinamika Fisika"}]'::jsonb,
            14,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '537.1'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '537.1',
            'Teori Fisika Listrik, Teori Kelistrikan Fisika',
            NULL,
            '537.1 Teori Fisika Listrik, Teori Kelistrikan Fisika',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '537' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Fisika"}]'::jsonb,
            '[{"file":"Kelas 530-539.pdf","page":15,"raw_title":"537.1 Teori Fisika Listrik, Teori Kelistrikan Fisika"}]'::jsonb,
            15,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '537.2'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '537.2',
            'Elektrostatistik, Elektrostatika',
            NULL,
            '537.2 Elektrostatistik, Elektrostatika',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '537' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Fisika"},{"type":"note","text":"Triboelektrisitas masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 530-539.pdf","page":15,"raw_title":"537.2 Elektrostatistik, Elektrostatika"}]'::jsonb,
            15,
            'Triboelektrisitas masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '537.5'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '537.5',
            'Elektrofisika, Elektronik Fisika',
            NULL,
            '537.5 Elektrofisika, Elektronik Fisika',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '537' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Fisika"},{"type":"note","text":"Elektronika kuantum masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 530-539.pdf","page":15,"raw_title":"537.5 Elektrofisika, Elektronik Fisika"}]'::jsonb,
            15,
            'Elektronika kuantum masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '537.6'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '537.6',
            'Elektrodinamik, Arus Listrik',
            NULL,
            '537.6 Elektrodinamik, Arus Listrik',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '537' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Fisika"},{"type":"note","text":"Karya komprehensif tentang arus listrik masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 530-539.pdf","page":15,"raw_title":"537.6 Elektrodinamik, Arus Listrik"}]'::jsonb,
            15,
            'Karya komprehensif tentang arus listrik masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '538.3'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '538.3',
            'Sifat-sifat Magnet, Fenomena Magnetik',
            NULL,
            '538.3 Sifat-sifat Magnet, Fenomena Magnetik',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '538' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Fisika"}]'::jsonb,
            '[{"file":"Kelas 530-539.pdf","page":16,"raw_title":"538.3 Sifat-sifat Magnet, Fenomena Magnetik"}]'::jsonb,
            16,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '538.4'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '538.4',
            'Substansi Magnet, Bahan Magnet',
            NULL,
            '538.4 Substansi Magnet, Bahan Magnet',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '538' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Fisika"}]'::jsonb,
            '[{"file":"Kelas 530-539.pdf","page":16,"raw_title":"538.4 Substansi Magnet, Bahan Magnet"}]'::jsonb,
            16,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '538.6'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '538.6',
            'Magnetohidrodinamik, Magnetohidrodinamika',
            NULL,
            '538.6 Magnetohidrodinamik, Magnetohidrodinamika',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '538' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Fisika"}]'::jsonb,
            '[{"file":"Kelas 530-539.pdf","page":17,"raw_title":"538.6 Magnetohidrodinamik, Magnetohidrodinamika"}]'::jsonb,
            17,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '538.7'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '538.7',
            'Geomagnetisme dan Gejala yang Berkaitan',
            NULL,
            '538.7 Geomagnetisme dan Gejala yang Berkaitan',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '538' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Fisika"}]'::jsonb,
            '[{"file":"Kelas 530-539.pdf","page":17,"raw_title":"538.7 Geomagnetisme dan Gejala yang Berkaitan"}]'::jsonb,
            17,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '538.781 - 538.789'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '538.781 - 538.789',
            'Survei Magnet di Lokasi Tertentu',
            NULL,
            '538.781 - 538.789 Survei Magnet di Lokasi Tertentu',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '538' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'number_range',
            'verified',
            'pending',
            TRUE,
            FALSE,
            '[{"type":"group_header","text":"Fisika"},{"type":"note","text":"Tambahkan pada nomor dasar 538.78 notasi 1 - 9 dari Tabel 2 ."},{"type":"example","text":"Contoh: survei magnet di Irlandia 538.78415."}]'::jsonb,
            '[{"file":"Kelas 530-539.pdf","page":17,"raw_title":"538.781 - 538.789 Survei Magnet di Lokasi Tertentu"}]'::jsonb,
            17,
            'Tambahkan pada nomor dasar 538.78 notasi 1 - 9 dari Tabel 2 .
Contoh: survei magnet di Irlandia 538.78415.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '538.791 - 538.799'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '538.791 - 538.799',
            'Penelitian Magnet di Lokasi Tertentu',
            NULL,
            '538.791 - 538.799 Penelitian Magnet di Lokasi Tertentu',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '538' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'number_range',
            'verified',
            'pending',
            TRUE,
            FALSE,
            '[{"type":"group_header","text":"Fisika"},{"type":"note","text":"Tambahkan pada nomor dasar 538.79 notasi 1 - 9 dari Tabel 2 ."},{"type":"example","text":"Contoh: penelitian magnet di Rusia 538.7947."}]'::jsonb,
            '[{"file":"Kelas 530-539.pdf","page":18,"raw_title":"538.791 - 538.799 Penelitian Magnet di Lokasi Tertentu"}]'::jsonb,
            18,
            'Tambahkan pada nomor dasar 538.79 notasi 1 - 9 dari Tabel 2 .
Contoh: penelitian magnet di Rusia 538.7947.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '539.1'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '539.1',
            'Struktur Materi Fisika, Struktur Zat Fisika',
            NULL,
            '539.1 Struktur Materi Fisika, Struktur Zat Fisika',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '539' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Fisika"}]'::jsonb,
            '[{"file":"Kelas 530-539.pdf","page":18,"raw_title":"539.1 Struktur Materi Fisika, Struktur Zat Fisika"}]'::jsonb,
            18,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '539.2'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '539.2',
            'Radiasi, Energi Radian',
            NULL,
            '539.2 Radiasi, Energi Radian',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '539' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Fisika"},{"type":"note","text":"Karya komprehensif tentang radiasi, radiasi fisika masuk ke kelas ini."},{"type":"note","text":"Begitu juga radiasi spektrum, radiasi elektromagnetik, radiasi gelombang."}]'::jsonb,
            '[{"file":"Kelas 530-539.pdf","page":18,"raw_title":"539.2 Radiasi, Energi Radian"}]'::jsonb,
            18,
            'Karya komprehensif tentang radiasi, radiasi fisika masuk ke kelas ini.
Begitu juga radiasi spektrum, radiasi elektromagnetik, radiasi gelombang.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '539.6'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '539.6',
            'Fisika Molekular',
            NULL,
            '539.6 Fisika Molekular',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '539' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Fisika"},{"type":"note","text":"Hubungan atom-atom dan molekul-molekul masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 530-539.pdf","page":19,"raw_title":"539.6 Fisika Molekular"}]'::jsonb,
            19,
            'Hubungan atom-atom dan molekul-molekul masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '539.7'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '539.7',
            'Fisika Atom, Fisika Nuklir',
            NULL,
            '539.7 Fisika Atom, Fisika Nuklir',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '539' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Fisika"}]'::jsonb,
            '[{"file":"Kelas 530-539.pdf","page":19,"raw_title":"539.7 Fisika Atom, Fisika Nuklir"}]'::jsonb,
            19,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '530.122'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '530.122',
            'Mekanika Matriks',
            NULL,
            '530.122 Mekanika Matriks',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '530.12' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Fisika"}]'::jsonb,
            '[{"file":"Kelas 530-539.pdf","page":3,"raw_title":"530.122 Mekanika Matriks"}]'::jsonb,
            3,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '530.136'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '530.136',
            'Teori Kinetik, Teori Kinetika, Teori Kinetis',
            NULL,
            '530.136 Teori Kinetik, Teori Kinetika, Teori Kinetis',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '530.13' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Fisika"}]'::jsonb,
            '[{"file":"Kelas 530-539.pdf","page":3,"raw_title":"530.136 Teori Kinetik, Teori Kinetika, Teori Kinetis"}]'::jsonb,
            3,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '530.138'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '530.138',
            'Teori Perpindahan Massa',
            NULL,
            '530.138 Teori Perpindahan Massa',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '530.13' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Fisika"}]'::jsonb,
            '[{"file":"Kelas 530-539.pdf","page":3,"raw_title":"530.138 Teori Perpindahan Massa"}]'::jsonb,
            3,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '530.141'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '530.141',
            'Teori Elektromagnetik',
            NULL,
            '530.141 Teori Elektromagnetik',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '530.14' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Fisika"}]'::jsonb,
            '[{"file":"Kelas 530-539.pdf","page":3,"raw_title":"530.141 Teori Elektromagnetik"}]'::jsonb,
            3,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '530.425'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '530.425',
            'Osmosis',
            NULL,
            '530.425 Osmosis',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '530.42' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Fisika"}]'::jsonb,
            '[{"file":"Kelas 530-539.pdf","page":4,"raw_title":"530.425 Osmosis"}]'::jsonb,
            4,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '530.444'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '530.444',
            'Ionisasi',
            NULL,
            '530.444 Ionisasi',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '530.44' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Fisika"},{"type":"note","text":"Karya komprehensif tentang ionisasi fisika masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 530-539.pdf","page":4,"raw_title":"530.444 Ionisasi"}]'::jsonb,
            4,
            'Karya komprehensif tentang ionisasi fisika masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '530.812'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '530.812',
            'Satuan Pengukuran dengan Sistem Metrik',
            NULL,
            '530.812 Satuan Pengukuran dengan Sistem Metrik',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '530.81' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Fisika"}]'::jsonb,
            '[{"file":"Kelas 530-539.pdf","page":4,"raw_title":"530.812 Satuan Pengukuran dengan Sistem Metrik"}]'::jsonb,
            4,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '530.813'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '530.813',
            'Satuan Pengukuran dengan Sistem British',
            NULL,
            '530.813 Satuan Pengukuran dengan Sistem British',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '530.81' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Fisika"},{"type":"note","text":"Sistem Imperial masuk ke kelas ini."},{"type":"note","text":"Mekanika Klasik"}]'::jsonb,
            '[{"file":"Kelas 530-539.pdf","page":4,"raw_title":"530.813 Satuan Pengukuran dengan Sistem British"}]'::jsonb,
            4,
            'Sistem Imperial masuk ke kelas ini.
Mekanika Klasik'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '531.32'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '531.32',
            'Getaran Benda Padat',
            NULL,
            '531.32 Getaran Benda Padat',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '531.3' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Fisika"}]'::jsonb,
            '[{"file":"Kelas 530-539.pdf","page":6,"raw_title":"531.32 Getaran Benda Padat"}]'::jsonb,
            6,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '531.33'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '531.33',
            'Gelombang Benda Padat',
            NULL,
            '531.33 Gelombang Benda Padat',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '531.3' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Fisika"}]'::jsonb,
            '[{"file":"Kelas 530-539.pdf","page":6,"raw_title":"531.33 Gelombang Benda Padat"}]'::jsonb,
            6,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '531.34'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '531.34',
            'Gerakan Berputar Benda Padat, Gerakan Rotasional Benda Padat',
            NULL,
            '531.34 Gerakan Berputar Benda Padat, Gerakan Rotasional Benda Padat',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '531.3' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Fisika"}]'::jsonb,
            '[{"file":"Kelas 530-539.pdf","page":6,"raw_title":"531.34 Gerakan Berputar Benda Padat, Gerakan Rotasional Benda Padat"}]'::jsonb,
            6,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '531.35'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '531.35',
            'Gaya Sentrifugal Benda Padat dan Gaya Sentripetal Benda Padat',
            NULL,
            '531.35 Gaya Sentrifugal Benda Padat dan Gaya Sentripetal Benda Padat',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '531.3' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Fisika"}]'::jsonb,
            '[{"file":"Kelas 530-539.pdf","page":6,"raw_title":"531.35 Gaya Sentrifugal Benda Padat dan Gaya Sentripetal Benda Padat"}]'::jsonb,
            6,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '531.38'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '531.38',
            'Perubahan Bentuk dan Tegangan Benda Padat',
            NULL,
            '531.38 Perubahan Bentuk dan Tegangan Benda Padat',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '531.3' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Fisika"}]'::jsonb,
            '[{"file":"Kelas 530-539.pdf","page":6,"raw_title":"531.38 Perubahan Bentuk dan Tegangan Benda Padat"}]'::jsonb,
            6,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '531.55'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '531.55',
            'Proyektil, Balistik',
            NULL,
            '531.55 Proyektil, Balistik',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '531.5' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Fisika"}]'::jsonb,
            '[{"file":"Kelas 530-539.pdf","page":7,"raw_title":"531.55 Proyektil, Balistik"}]'::jsonb,
            7,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '531.62'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '531.62',
            'Konservasi Energi',
            NULL,
            '531.62 Konservasi Energi',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '531.6' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Fisika"}]'::jsonb,
            '[{"file":"Kelas 530-539.pdf","page":7,"raw_title":"531.62 Konservasi Energi"}]'::jsonb,
            7,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '531.68'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '531.68',
            'Transformasi Energi Fisika, Perpindahan Energi Fisika',
            NULL,
            '531.68 Transformasi Energi Fisika, Perpindahan Energi Fisika',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '531.6' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Fisika"},{"type":"note","text":"Bentuk-bentuk energi masuk ke kelas ini."},{"type":"note","text":"Mekanika Fluida"}]'::jsonb,
            '[{"file":"Kelas 530-539.pdf","page":7,"raw_title":"531.68 Transformasi Energi Fisika, Perpindahan Energi Fisika"}]'::jsonb,
            7,
            'Bentuk-bentuk energi masuk ke kelas ini.
Mekanika Fluida'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '531.112'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '531.112',
            'Kinematik, Kinematika, Kenematis',
            NULL,
            '531.112 Kinematik, Kinematika, Kenematis',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '531.11' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Fisika"},{"type":"note","text":"Gerakan massa dan tenaga, gerakan linear, gerakan relatif, gerakan akselerasi masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 530-539.pdf","page":5,"raw_title":"531.112 Kinematik, Kinematika, Kenematis"}]'::jsonb,
            5,
            'Gerakan massa dan tenaga, gerakan linear, gerakan relatif, gerakan akselerasi masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '531.113'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '531.113',
            'Kinetik, Kinetika, Kinetis',
            NULL,
            '531.113 Kinetik, Kinetika, Kinetis',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '531.11' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Fisika"},{"type":"note","text":"Gaya sentrifugal dan sentripetal kinetik masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 530-539.pdf","page":5,"raw_title":"531.113 Kinetik, Kinetika, Kinetis"}]'::jsonb,
            5,
            'Gaya sentrifugal dan sentripetal kinetik masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '531.382'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '531.382',
            'Elastisitas Benda Padat, Kelenturan Benda Padat',
            NULL,
            '531.382 Elastisitas Benda Padat, Kelenturan Benda Padat',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '531.38' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Fisika"},{"type":"note","text":"Perubahan bentuk sementara masuk ke kelas ini."},{"type":"note","text":"Begitu juga hukum Hooke."}]'::jsonb,
            '[{"file":"Kelas 530-539.pdf","page":6,"raw_title":"531.382 Elastisitas Benda Padat, Kelenturan Benda Padat"}]'::jsonb,
            6,
            'Perubahan bentuk sementara masuk ke kelas ini.
Begitu juga hukum Hooke.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '531.385'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '531.385',
            'Plastisitas Benda Padat',
            NULL,
            '531.385 Plastisitas Benda Padat',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '531.38' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Fisika"},{"type":"note","text":"Perubahan bentuk permanen masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 530-539.pdf","page":6,"raw_title":"531.385 Plastisitas Benda Padat"}]'::jsonb,
            6,
            'Perubahan bentuk permanen masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '531.1133'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '531.1133',
            'Mekanika Gelombang',
            NULL,
            '531.1133 Mekanika Gelombang',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '531.113' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Fisika"},{"type":"note","text":"Gelombang mekanika klasik, gelombang kejut masuk ke kelas ini."},{"type":"note","text":"Begitu juga reologi."}]'::jsonb,
            '[{"file":"Kelas 530-539.pdf","page":5,"raw_title":"531.1133 Mekanika Gelombang"}]'::jsonb,
            5,
            'Gelombang mekanika klasik, gelombang kejut masuk ke kelas ini.
Begitu juga reologi.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '532.25'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '532.25',
            'Daya Apung Hidrostatistik',
            NULL,
            '532.25 Daya Apung Hidrostatistik',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '532.2' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Fisika"},{"type":"note","text":"Mengapung, tenggelam masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 530-539.pdf","page":8,"raw_title":"532.25 Daya Apung Hidrostatistik"}]'::jsonb,
            8,
            'Mengapung, tenggelam masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '532.051'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '532.051',
            'Arus Mekanika Fluida',
            NULL,
            '532.051 Arus Mekanika Fluida',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '532.05' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Fisika"},{"type":"note","text":"Arus laminar, transisional, turbulensi dalam mekanika fluida masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 530-539.pdf","page":8,"raw_title":"532.051 Arus Mekanika Fluida"}]'::jsonb,
            8,
            'Arus laminar, transisional, turbulensi dalam mekanika fluida masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '532.51'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '532.51',
            'Arus Mekanika Likuida',
            NULL,
            '532.51 Arus Mekanika Likuida',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '532.5' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Fisika"},{"type":"note","text":"Arus laminar, transisional, turbulensi dalam mekanika likuida masuk ke kelas ini."},{"type":"note","text":"Mekanika Gas"}]'::jsonb,
            '[{"file":"Kelas 530-539.pdf","page":9,"raw_title":"532.51 Arus Mekanika Likuida"}]'::jsonb,
            9,
            'Arus laminar, transisional, turbulensi dalam mekanika likuida masuk ke kelas ini.
Mekanika Gas'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '532.059'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '532.059',
            'Gelombang Mekanika Fluida',
            NULL,
            '532.059 Gelombang Mekanika Fluida',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '532.05' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Fisika"}]'::jsonb,
            '[{"file":"Kelas 530-539.pdf","page":8,"raw_title":"532.059 Gelombang Mekanika Fluida"}]'::jsonb,
            8,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '532.0072'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '532.0072',
            'Riset Penelitian Mekanika Fluida',
            NULL,
            '532.0072 Riset Penelitian Mekanika Fluida',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '532.007' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Fisika"},{"type":"note","text":"Eksperimen mekanika fluida, percobaan mekanika fluida masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 530-539.pdf","page":8,"raw_title":"532.0072 Riset Penelitian Mekanika Fluida"}]'::jsonb,
            8,
            'Eksperimen mekanika fluida, percobaan mekanika fluida masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '533.21'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '533.21',
            'Arus Mekanika Gas',
            NULL,
            '533.21 Arus Mekanika Gas',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '533.2' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Fisika"},{"type":"note","text":"Arus laminar, transisional, turbulensi dalam mekanika gas masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 530-539.pdf","page":9,"raw_title":"533.21 Arus Mekanika Gas"}]'::jsonb,
            9,
            'Arus laminar, transisional, turbulensi dalam mekanika gas masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '533.27'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '533.27',
            'Arus Kecepatan dalam Mekanika Gas',
            NULL,
            '533.27 Arus Kecepatan dalam Mekanika Gas',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '533.2' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Fisika"},{"type":"note","text":"Arus kecepatan subsonik, transonik, supersonik, hipersonik masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 530-539.pdf","page":9,"raw_title":"533.27 Arus Kecepatan dalam Mekanika Gas"}]'::jsonb,
            9,
            'Arus kecepatan subsonik, transonik, supersonik, hipersonik masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '533.61'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '533.61',
            'Aerostatik',
            NULL,
            '533.61 Aerostatik',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '533.6' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Fisika"}]'::jsonb,
            '[{"file":"Kelas 530-539.pdf","page":10,"raw_title":"533.61 Aerostatik"}]'::jsonb,
            10,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '533.62'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '533.62',
            'Aerodinamik',
            NULL,
            '533.62 Aerodinamik',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '533.6' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Fisika"}]'::jsonb,
            '[{"file":"Kelas 530-539.pdf","page":10,"raw_title":"533.62 Aerodinamik"}]'::jsonb,
            10,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '534.202'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '534.202',
            'Kecepatan Suara, Kecepatan Bunyi',
            NULL,
            '534.202 Kecepatan Suara, Kecepatan Bunyi',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '534.2' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Fisika"}]'::jsonb,
            '[{"file":"Kelas 530-539.pdf","page":10,"raw_title":"534.202 Kecepatan Suara, Kecepatan Bunyi"}]'::jsonb,
            10,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '534.204'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '534.204',
            'Pantulan Suara, Pantulan Bunyi, Echo',
            NULL,
            '534.204 Pantulan Suara, Pantulan Bunyi, Echo',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '534.2' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Fisika"}]'::jsonb,
            '[{"file":"Kelas 530-539.pdf","page":10,"raw_title":"534.204 Pantulan Suara, Pantulan Bunyi, Echo"}]'::jsonb,
            10,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '534.208'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '534.208',
            'Penyerapan Suara, Penyerapan Bunyi',
            NULL,
            '534.208 Penyerapan Suara, Penyerapan Bunyi',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '534.2' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Fisika"}]'::jsonb,
            '[{"file":"Kelas 530-539.pdf","page":10,"raw_title":"534.208 Penyerapan Suara, Penyerapan Bunyi"}]'::jsonb,
            10,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '535.22'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '535.22',
            'Intensitas Cahaya, Kekuatan Cahaya',
            NULL,
            '535.22 Intensitas Cahaya, Kekuatan Cahaya',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '535.2' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Fisika"}]'::jsonb,
            '[{"file":"Kelas 530-539.pdf","page":11,"raw_title":"535.22 Intensitas Cahaya, Kekuatan Cahaya"}]'::jsonb,
            11,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '535.24'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '535.24',
            'Kecepatan Cahaya',
            NULL,
            '535.24 Kecepatan Cahaya',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '535.2' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Fisika"}]'::jsonb,
            '[{"file":"Kelas 530-539.pdf","page":11,"raw_title":"535.24 Kecepatan Cahaya"}]'::jsonb,
            11,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '535.42'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '535.42',
            'Difraksi Cahaya',
            NULL,
            '535.42 Difraksi Cahaya',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '535.4' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Fisika"},{"type":"note","text":"Perpencaran cahaya, gangguan cahaya masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 530-539.pdf","page":12,"raw_title":"535.42 Difraksi Cahaya"}]'::jsonb,
            12,
            'Perpencaran cahaya, gangguan cahaya masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '535.52'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '535.52',
            'Polarisasi Sinar',
            NULL,
            '535.52 Polarisasi Sinar',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '535.5' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Fisika"}]'::jsonb,
            '[{"file":"Kelas 530-539.pdf","page":12,"raw_title":"535.52 Polarisasi Sinar"}]'::jsonb,
            12,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '535.84'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '535.84',
            'Spektroskopi Fisika',
            NULL,
            '535.84 Spektroskopi Fisika',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '535.8' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Fisika"}]'::jsonb,
            '[{"file":"Kelas 530-539.pdf","page":12,"raw_title":"535.84 Spektroskopi Fisika"}]'::jsonb,
            12,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '535.323'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '535.323',
            'Pantulan Cahaya',
            NULL,
            '535.323 Pantulan Cahaya',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '535.3' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Fisika"}]'::jsonb,
            '[{"file":"Kelas 530-539.pdf","page":12,"raw_title":"535.323 Pantulan Cahaya"}]'::jsonb,
            12,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '535.324'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '535.324',
            'Pembiasan Cahaya, Pembelokan Cahaya',
            NULL,
            '535.324 Pembiasan Cahaya, Pembelokan Cahaya',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '535.3' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Fisika"},{"type":"exclusion_note","text":"Jangan digunakan untuk pelangi; kelaskan di 551.567."}]'::jsonb,
            '[{"file":"Kelas 530-539.pdf","page":12,"raw_title":"535.324 Pembiasan Cahaya, Pembelokan Cahaya"}]'::jsonb,
            12,
            'Jangan digunakan untuk pelangi; kelaskan di 551.567.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '535.326'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '535.326',
            'Penyerapan Cahaya',
            NULL,
            '535.326 Penyerapan Cahaya',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '535.3' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Fisika"}]'::jsonb,
            '[{"file":"Kelas 530-539.pdf","page":12,"raw_title":"535.326 Penyerapan Cahaya"}]'::jsonb,
            12,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '535.843'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '535.843',
            'Spektroskopi Cahaya',
            NULL,
            '535.843 Spektroskopi Cahaya',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '535.84' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Fisika"},{"type":"note","text":"Spektrum cahaya masuk ke kelas ini."},{"type":"note","text":"Begitu juga efek Raman."},{"type":"note","text":"Panas"}]'::jsonb,
            '[{"file":"Kelas 530-539.pdf","page":13,"raw_title":"535.843 Spektroskopi Cahaya"}]'::jsonb,
            13,
            'Spektrum cahaya masuk ke kelas ini.
Begitu juga efek Raman.
Panas'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '535.220287'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '535.220287',
            'Fotometri',
            NULL,
            '535.220287 Fotometri',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '535.22' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Fisika"},{"type":"note","text":"Karya komprehensif tentang fotometri masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 530-539.pdf","page":11,"raw_title":"535.220287 Fotometri"}]'::jsonb,
            11,
            'Karya komprehensif tentang fotometri masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '536.23'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '536.23',
            'Konduksi Panas, Konduksi Kalor',
            NULL,
            '536.23 Konduksi Panas, Konduksi Kalor',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '536.2' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Fisika"},{"type":"note","text":"Perpindahan panas di benda padat, perpindahan kalor di benda padat masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 530-539.pdf","page":13,"raw_title":"536.23 Konduksi Panas, Konduksi Kalor"}]'::jsonb,
            13,
            'Perpindahan panas di benda padat, perpindahan kalor di benda padat masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '536.25'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '536.25',
            'Konveksi Panas, Konveksi Kalor',
            NULL,
            '536.25 Konveksi Panas, Konveksi Kalor',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '536.2' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Fisika"},{"type":"note","text":"Perpindahan panas di benda cair, perpindahan kalor di benda cair masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 530-539.pdf","page":13,"raw_title":"536.25 Konveksi Panas, Konveksi Kalor"}]'::jsonb,
            13,
            'Perpindahan panas di benda cair, perpindahan kalor di benda cair masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '536.41'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '536.41',
            'Pemuaian dan Penyusutan Zat',
            NULL,
            '536.41 Pemuaian dan Penyusutan Zat',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '536.4' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Fisika"},{"type":"note","text":"Koefisien pemuaian masuk ke kelas ini."},{"type":"note","text":"Begitu juga memuai, menyusut, mengembang, menciut."}]'::jsonb,
            '[{"file":"Kelas 530-539.pdf","page":13,"raw_title":"536.41 Pemuaian dan Penyusutan Zat"}]'::jsonb,
            13,
            'Koefisien pemuaian masuk ke kelas ini.
Begitu juga memuai, menyusut, mengembang, menciut.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '536.42'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '536.42',
            'Pencairan, Peleburan dan Pengerasan, Pembekuan Zat',
            NULL,
            '536.42 Pencairan, Peleburan dan Pengerasan, Pembekuan Zat',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '536.4' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Fisika"},{"type":"note","text":"Titik beku masuk ke kelas ini."},{"type":"note","text":"Begitu juga mencair, melebur, mengeras, memadat, membeku."}]'::jsonb,
            '[{"file":"Kelas 530-539.pdf","page":14,"raw_title":"536.42 Pencairan, Peleburan dan Pengerasan, Pembekuan Zat"}]'::jsonb,
            14,
            'Titik beku masuk ke kelas ini.
Begitu juga mencair, melebur, mengeras, memadat, membeku.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '536.51'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '536.51',
            'Pengukuran Suhu Normal dan Suhu Rata-rata',
            NULL,
            '536.51 Pengukuran Suhu Normal dan Suhu Rata-rata',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '536.5' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Fisika"}]'::jsonb,
            '[{"file":"Kelas 530-539.pdf","page":14,"raw_title":"536.51 Pengukuran Suhu Normal dan Suhu Rata-rata"}]'::jsonb,
            14,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '536.54'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '536.54',
            'Pengukuran Suhu Rendah',
            NULL,
            '536.54 Pengukuran Suhu Rendah',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '536.5' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Fisika"}]'::jsonb,
            '[{"file":"Kelas 530-539.pdf","page":14,"raw_title":"536.54 Pengukuran Suhu Rendah"}]'::jsonb,
            14,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '536.57'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '536.57',
            'Temperatur Tinggi, Suhu Tinggi',
            NULL,
            '536.57 Temperatur Tinggi, Suhu Tinggi',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '536.5' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Fisika"}]'::jsonb,
            '[{"file":"Kelas 530-539.pdf","page":14,"raw_title":"536.57 Temperatur Tinggi, Suhu Tinggi"}]'::jsonb,
            14,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '536.71'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '536.71',
            'Teori Termodinamika',
            NULL,
            '536.71 Teori Termodinamika',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '536.7' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Fisika"},{"type":"note","text":"Hukum Joule, siklus Carnot, hukum termodinamika, formula Maxwell masuk ke kelas ini."},{"type":"note","text":"Begitu juga hukum termodinamika."}]'::jsonb,
            '[{"file":"Kelas 530-539.pdf","page":14,"raw_title":"536.71 Teori Termodinamika"}]'::jsonb,
            14,
            'Hukum Joule, siklus Carnot, hukum termodinamika, formula Maxwell masuk ke kelas ini.
Begitu juga hukum termodinamika.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '536.73'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '536.73',
            'Entropi',
            NULL,
            '536.73 Entropi',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '536.7' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Fisika"},{"type":"note","text":"Fisika Listrik"}]'::jsonb,
            '[{"file":"Kelas 530-539.pdf","page":14,"raw_title":"536.73 Entropi"}]'::jsonb,
            14,
            'Fisika Listrik'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '536.50287'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '536.50287',
            'Termometer',
            NULL,
            '536.50287 Termometer',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '536.5' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Fisika"}]'::jsonb,
            '[{"file":"Kelas 530-539.pdf","page":14,"raw_title":"536.50287 Termometer"}]'::jsonb,
            14,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '537.24'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '537.24',
            'Dialektrik, Dialektrika',
            NULL,
            '537.24 Dialektrik, Dialektrika',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '537.2' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Fisika"},{"type":"note","text":"Elektret, elektrokapilaritas, elektrostriksi masuk ke kelas ini."},{"type":"note","text":"Begitu juga piezoelelektrisitas, ferroeelektrisitas."}]'::jsonb,
            '[{"file":"Kelas 530-539.pdf","page":15,"raw_title":"537.24 Dialektrik, Dialektrika"}]'::jsonb,
            15,
            'Elektret, elektrokapilaritas, elektrostriksi masuk ke kelas ini.
Begitu juga piezoelelektrisitas, ferroeelektrisitas.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '537.54'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '537.54',
            'Fenomena Fotoelektrik',
            NULL,
            '537.54 Fenomena Fotoelektrik',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '537.5' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Fisika"},{"type":"note","text":"Fotokonduktivitas, fotoemisi, fotovoltaik masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 530-539.pdf","page":15,"raw_title":"537.54 Fenomena Fotoelektrik"}]'::jsonb,
            15,
            'Fotokonduktivitas, fotoemisi, fotovoltaik masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '537.56'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '537.56',
            'Optik Elektron dan Optik Ion',
            NULL,
            '537.56 Optik Elektron dan Optik Ion',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '537.5' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Fisika"}]'::jsonb,
            '[{"file":"Kelas 530-539.pdf","page":15,"raw_title":"537.56 Optik Elektron dan Optik Ion"}]'::jsonb,
            15,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '537.62'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '537.62',
            'Konduktivitas dan Resistansi',
            NULL,
            '537.62 Konduktivitas dan Resistansi',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '537.6' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Fisika"},{"type":"note","text":"Konduktor dan resistor masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 530-539.pdf","page":16,"raw_title":"537.62 Konduktivitas dan Resistansi"}]'::jsonb,
            16,
            'Konduktor dan resistor masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '537.65'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '537.65',
            'Termoelektrisitas',
            NULL,
            '537.65 Termoelektrisitas',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '537.6' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Fisika"},{"type":"note","text":"Magnetisme"}]'::jsonb,
            '[{"file":"Kelas 530-539.pdf","page":16,"raw_title":"537.65 Termoelektrisitas"}]'::jsonb,
            16,
            'Magnetisme'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '537.534'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '537.534',
            'Elektronika Gelombang Radio dan Elektronika Gelombang Mikro',
            NULL,
            '537.534 Elektronika Gelombang Radio dan Elektronika Gelombang Mikro',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '537.5' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Fisika"}]'::jsonb,
            '[{"file":"Kelas 530-539.pdf","page":15,"raw_title":"537.534 Elektronika Gelombang Radio dan Elektronika Gelombang Mikro"}]'::jsonb,
            15,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '537.622'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '537.622',
            'Semikonduktivitas',
            NULL,
            '537.622 Semikonduktivitas',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '537.62' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Fisika"},{"type":"note","text":"Semikonduktor masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 530-539.pdf","page":16,"raw_title":"537.622 Semikonduktivitas"}]'::jsonb,
            16,
            'Semikonduktor masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '537.623'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '537.623',
            'Superkonduktivitas',
            NULL,
            '537.623 Superkonduktivitas',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '537.62' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Fisika"},{"type":"note","text":"Superkonduktor masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 530-539.pdf","page":16,"raw_title":"537.623 Superkonduktivitas"}]'::jsonb,
            16,
            'Superkonduktor masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '538.36'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '538.36',
            'Resonan Magnetik',
            NULL,
            '538.36 Resonan Magnetik',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '538.3' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Fisika"},{"type":"note","text":"Resonansi Magnetik Nuklir (NMR), Resonansi Kuadrupol Nuklir (NQR), Resonansi Ganda Nuklir Elektron (ENDOR), Resonansi"},{"type":"note","text":"Paramagnetik Elektron (EPR), Resonansi Spin Elektron (ESR) masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 530-539.pdf","page":16,"raw_title":"538.36 Resonan Magnetik"}]'::jsonb,
            16,
            'Resonansi Magnetik Nuklir (NMR), Resonansi Kuadrupol Nuklir (NQR), Resonansi Ganda Nuklir Elektron (ENDOR), Resonansi
Paramagnetik Elektron (EPR), Resonansi Spin Elektron (ESR) masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '538.42'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '538.42',
            'Diamagnetisme',
            NULL,
            '538.42 Diamagnetisme',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '538.4' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Fisika"}]'::jsonb,
            '[{"file":"Kelas 530-539.pdf","page":16,"raw_title":"538.42 Diamagnetisme"}]'::jsonb,
            16,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '538.43'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '538.43',
            'Paramagnetisme',
            NULL,
            '538.43 Paramagnetisme',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '538.4' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Fisika"}]'::jsonb,
            '[{"file":"Kelas 530-539.pdf","page":16,"raw_title":"538.43 Paramagnetisme"}]'::jsonb,
            16,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '538.44'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '538.44',
            'Pendidihan dan Pengembunan',
            NULL,
            '538.44 Pendidihan dan Pengembunan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '538.4' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Fisika"},{"type":"note","text":"Titik didih masuk ke kelas ini."},{"type":"note","text":"Begitu juga mendidih, menguap, menghablur, menyublim."}]'::jsonb,
            '[{"file":"Kelas 530-539.pdf","page":14,"raw_title":"538.44 Pendidihan dan Pengembunan"},{"file":"Kelas 530-539.pdf","page":17,"raw_title":"538.44 Ferromagnetisme"}]'::jsonb,
            14,
            'Titik didih masuk ke kelas ini.
Begitu juga mendidih, menguap, menghablur, menyublim.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '538.45'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '538.45',
            'Ferrimagnetisme',
            NULL,
            '538.45 Ferrimagnetisme',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '538.4' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Fisika"}]'::jsonb,
            '[{"file":"Kelas 530-539.pdf","page":17,"raw_title":"538.45 Ferrimagnetisme"}]'::jsonb,
            17,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '538.72'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '538.72',
            'Magnet Bumi',
            NULL,
            '538.72 Magnet Bumi',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '538.7' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Fisika"},{"type":"note","text":"Medan magnet bumi masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 530-539.pdf","page":17,"raw_title":"538.72 Magnet Bumi"}]'::jsonb,
            17,
            'Medan magnet bumi masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '538.74'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '538.74',
            'Magnetisme Sementara',
            NULL,
            '538.74 Magnetisme Sementara',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '538.7' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Fisika"},{"type":"note","text":"Badai magnetik masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 530-539.pdf","page":17,"raw_title":"538.74 Magnetisme Sementara"}]'::jsonb,
            17,
            'Badai magnetik masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '538.78'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '538.78',
            'Survei Magnet',
            NULL,
            '538.78 Survei Magnet',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '538.7' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Fisika"}]'::jsonb,
            '[{"file":"Kelas 530-539.pdf","page":17,"raw_title":"538.78 Survei Magnet"}]'::jsonb,
            17,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '538.79'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '538.79',
            'Penelitian Magnet',
            NULL,
            '538.79 Penelitian Magnet',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '538.7' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Fisika"},{"type":"note","text":"Tambahkan pada nomor dasar 538.79 notasi dari Tabel 2 Perluasan Wilayah Indonesia untuk lokasi yang lebih rinci."},{"type":"example","text":"Contoh: penelitian magnet di Tenggarong Kutai Kartanegara 538.795983832."},{"type":"note","text":"Fisika Modern"}]'::jsonb,
            '[{"file":"Kelas 530-539.pdf","page":18,"raw_title":"538.79 Penelitian Magnet"},{"file":"Kelas 530-539.pdf","page":18,"raw_title":"538.79 Penelitian Magnet di Indonesia"}]'::jsonb,
            18,
            'Tambahkan pada nomor dasar 538.79 notasi dari Tabel 2 Perluasan Wilayah Indonesia untuk lokasi yang lebih rinci.
Contoh: penelitian magnet di Tenggarong Kutai Kartanegara 538.795983832.
Fisika Modern'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '538.727'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '538.727',
            'Paleomagnetisme',
            NULL,
            '538.727 Paleomagnetisme',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '538.72' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Fisika"}]'::jsonb,
            '[{"file":"Kelas 530-539.pdf","page":17,"raw_title":"538.727 Paleomagnetisme"}]'::jsonb,
            17,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '538.766'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '538.766',
            'Magnetosfer',
            NULL,
            '538.766 Magnetosfer',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '538.7' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Fisika"},{"type":"note","text":"Sabuk Van Allen, Lapisan Kennely-Heaviside, Lapisan Appleton masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 530-539.pdf","page":17,"raw_title":"538.766 Magnetosfer"}]'::jsonb,
            17,
            'Sabuk Van Allen, Lapisan Kennely-Heaviside, Lapisan Appleton masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '538.768'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '538.768',
            'Aurora',
            NULL,
            '538.768 Aurora',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '538.7' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Fisika"}]'::jsonb,
            '[{"file":"Kelas 530-539.pdf","page":17,"raw_title":"538.768 Aurora"}]'::jsonb,
            17,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '538.78598'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '538.78598',
            'Survei Magnet di Indonesia',
            NULL,
            '538.78598 Survei Magnet di Indonesia',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '538.78' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Fisika"},{"type":"note","text":"Tambahkan pada nomor dasar 538.78 notasi dari Tabel 2 Perluasan Wilayah Indonesia untuk lokasi yang lebih rinci."},{"type":"example","text":"Contoh: survei magnet di Balikpapan 538.785983811."}]'::jsonb,
            '[{"file":"Kelas 530-539.pdf","page":17,"raw_title":"538.78598 Survei Magnet di Indonesia"}]'::jsonb,
            17,
            'Tambahkan pada nomor dasar 538.78 notasi dari Tabel 2 Perluasan Wilayah Indonesia untuk lokasi yang lebih rinci.
Contoh: survei magnet di Balikpapan 538.785983811.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '539.12'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '539.12',
            'Struktur Molekul Fisika',
            NULL,
            '539.12 Struktur Molekul Fisika',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '539.1' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Fisika"},{"type":"exclusion_note","text":"Jangan digunakan untuk hubungan atom dan molekul fisika; kelaskan di 539.6."}]'::jsonb,
            '[{"file":"Kelas 530-539.pdf","page":18,"raw_title":"539.12 Struktur Molekul Fisika"}]'::jsonb,
            18,
            'Jangan digunakan untuk hubungan atom dan molekul fisika; kelaskan di 539.6.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '539.14'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '539.14',
            'Struktur Atom Fisika',
            NULL,
            '539.14 Struktur Atom Fisika',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '539.1' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Fisika"}]'::jsonb,
            '[{"file":"Kelas 530-539.pdf","page":18,"raw_title":"539.14 Struktur Atom Fisika"}]'::jsonb,
            18,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '539.72'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '539.72',
            'Partikel Fisika',
            NULL,
            '539.72 Partikel Fisika',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '539.7' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Fisika"},{"type":"note","text":"Antipartikel masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 530-539.pdf","page":19,"raw_title":"539.72 Partikel Fisika"}]'::jsonb,
            19,
            'Antipartikel masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '539.73'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '539.73',
            'Akselerasi Partikel, Percepatan Partikel',
            NULL,
            '539.73 Akselerasi Partikel, Percepatan Partikel',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '539.7' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Fisika"},{"type":"note","text":"Akselerasi partikel dengan tegangan tinggi, akselerasi partikel dengan resonansi masuk ke kelas ini."},{"type":"note","text":"Begitu juga akselerasi partikel dengan induksi, akselerasi partikel dengan sinkronisasi."}]'::jsonb,
            '[{"file":"Kelas 530-539.pdf","page":20,"raw_title":"539.73 Akselerasi Partikel, Percepatan Partikel"}]'::jsonb,
            20,
            'Akselerasi partikel dengan tegangan tinggi, akselerasi partikel dengan resonansi masuk ke kelas ini.
Begitu juga akselerasi partikel dengan induksi, akselerasi partikel dengan sinkronisasi.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '539.74'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '539.74',
            'Struktur Nuklir',
            NULL,
            '539.74 Struktur Nuklir',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '539.7' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Fisika"},{"type":"note","text":"Isotop, struktur isotop, struktur nuklid, model nuklir masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 530-539.pdf","page":20,"raw_title":"539.74 Struktur Nuklir"}]'::jsonb,
            20,
            'Isotop, struktur isotop, struktur nuklid, model nuklir masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '539.75'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '539.75',
            'Aktivitas Nuklir',
            NULL,
            '539.75 Aktivitas Nuklir',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '539.7' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Fisika"},{"type":"note","text":"Reaksi berantai masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 530-539.pdf","page":20,"raw_title":"539.75 Aktivitas Nuklir"}]'::jsonb,
            20,
            'Reaksi berantai masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '539.76'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '539.76',
            'Fisika Energi Tinggi, Fisika Tenaga Tinggi',
            NULL,
            '539.76 Fisika Energi Tinggi, Fisika Tenaga Tinggi',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '539.7' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Fisika"}]'::jsonb,
            '[{"file":"Kelas 530-539.pdf","page":20,"raw_title":"539.76 Fisika Energi Tinggi, Fisika Tenaga Tinggi"}]'::jsonb,
            20,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '539.721'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '539.721',
            'Partikel Subatom Khusus',
            NULL,
            '539.721 Partikel Subatom Khusus',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '539.72' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Fisika"},{"type":"note","text":"Partikel Boson, partikel Fermion, partikel Regge pole masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 530-539.pdf","page":19,"raw_title":"539.721 Partikel Subatom Khusus"}]'::jsonb,
            19,
            'Partikel Boson, partikel Fermion, partikel Regge pole masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '539.722'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '539.722',
            'Radiasi Ioniasi',
            NULL,
            '539.722 Radiasi Ioniasi',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '539.72' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Fisika"}]'::jsonb,
            '[{"file":"Kelas 530-539.pdf","page":19,"raw_title":"539.722 Radiasi Ioniasi"}]'::jsonb,
            19,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '539.725'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '539.725',
            'Karakteristik Partikel',
            NULL,
            '539.725 Karakteristik Partikel',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '539.72' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Fisika"},{"type":"note","text":"Teori string, teori superstring masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 530-539.pdf","page":20,"raw_title":"539.725 Karakteristik Partikel"}]'::jsonb,
            20,
            'Teori string, teori superstring masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '539.752'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '539.752',
            'Radioaktivitas Alam, Radioaktif Alam',
            NULL,
            '539.752 Radioaktivitas Alam, Radioaktif Alam',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '539.75' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Fisika"},{"type":"note","text":"Karya komprehensif tentang substansi radioaktif, radioaktivitas, dan radioaktif masuk ke kelas ini."},{"type":"note","text":"Begitu juga skema peluruhan."}]'::jsonb,
            '[{"file":"Kelas 530-539.pdf","page":20,"raw_title":"539.752 Radioaktivitas Alam, Radioaktif Alam"}]'::jsonb,
            20,
            'Karya komprehensif tentang substansi radioaktif, radioaktivitas, dan radioaktif masuk ke kelas ini.
Begitu juga skema peluruhan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '539.753'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '539.753',
            'Radioaktivitas Buatan, Radioaktif Buatan',
            NULL,
            '539.753 Radioaktivitas Buatan, Radioaktif Buatan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '539.75' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Fisika"}]'::jsonb,
            '[{"file":"Kelas 530-539.pdf","page":20,"raw_title":"539.753 Radioaktivitas Buatan, Radioaktif Buatan"}]'::jsonb,
            20,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '539.754'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '539.754',
            'Interaksi Partikel Fundamental',
            NULL,
            '539.754 Interaksi Partikel Fundamental',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '539.75' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Fisika"}]'::jsonb,
            '[{"file":"Kelas 530-539.pdf","page":20,"raw_title":"539.754 Interaksi Partikel Fundamental"}]'::jsonb,
            20,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '539.756'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '539.756',
            'Reaksi Fotonuklir',
            NULL,
            '539.756 Reaksi Fotonuklir',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '539.75' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Fisika"}]'::jsonb,
            '[{"file":"Kelas 530-539.pdf","page":20,"raw_title":"539.756 Reaksi Fotonuklir"}]'::jsonb,
            20,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '539.762'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '539.762',
            'Fisi Nuklir',
            NULL,
            '539.762 Fisi Nuklir',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '539.76' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Fisika"}]'::jsonb,
            '[{"file":"Kelas 530-539.pdf","page":20,"raw_title":"539.762 Fisi Nuklir"}]'::jsonb,
            20,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '539.764'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '539.764',
            'Fusi Nuklir, Reaksi Termonuklir',
            NULL,
            '539.764 Fusi Nuklir, Reaksi Termonuklir',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '539.76' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Fisika"}]'::jsonb,
            '[{"file":"Kelas 530-539.pdf","page":20,"raw_title":"539.764 Fusi Nuklir, Reaksi Termonuklir"}]'::jsonb,
            20,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '539.7211'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '539.7211',
            'Partikel Lepton',
            NULL,
            '539.7211 Partikel Lepton',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '539.721' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Fisika"},{"type":"note","text":"Elektron, Muon, Mu-meson masuk ke kelas ini."},{"type":"note","text":"Begitu juga partikel beta."}]'::jsonb,
            '[{"file":"Kelas 530-539.pdf","page":19,"raw_title":"539.7211 Partikel Lepton"}]'::jsonb,
            19,
            'Elektron, Muon, Mu-meson masuk ke kelas ini.
Begitu juga partikel beta.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '539.7212'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '539.7212',
            'Partikel Nukleon',
            NULL,
            '539.7212 Partikel Nukleon',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '539.721' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Fisika"},{"type":"note","text":"Proton, neutron, positron, neutrion, hadron, antiproton, meson, pi-meson, K-meson, baryon, hyperon, photon, quarks/kuark masuk ke"},{"type":"note","text":"kelas ini."}]'::jsonb,
            '[{"file":"Kelas 530-539.pdf","page":19,"raw_title":"539.7212 Partikel Nukleon"}]'::jsonb,
            19,
            'Proton, neutron, positron, neutrion, hadron, antiproton, meson, pi-meson, K-meson, baryon, hyperon, photon, quarks/kuark masuk ke
kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '539.7222'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '539.7222',
            'Sinar Gamma, Sinar X',
            NULL,
            '539.7222 Sinar Gamma, Sinar X',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '539.722' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Fisika"},{"type":"note","text":"Karya komprehensif tentang sinar gamma dan sinar X masuk ke kelas ini."},{"type":"note","text":"Sinar gamma saja atau sinar X saja masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 530-539.pdf","page":19,"raw_title":"539.7222 Sinar Gamma, Sinar X"}]'::jsonb,
            19,
            'Karya komprehensif tentang sinar gamma dan sinar X masuk ke kelas ini.
Sinar gamma saja atau sinar X saja masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '539.72223'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '539.72223',
            'Sinar Kosmis',
            NULL,
            '539.72223 Sinar Kosmis',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '539.7222' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Fisika"}]'::jsonb,
            '[{"file":"Kelas 530-539.pdf","page":19,"raw_title":"539.72223 Sinar Kosmis"}]'::jsonb,
            19,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    RAISE NOTICE 'DDC 530–539 (Fisika) Selesai: % baru dimasukkan, % dilewati.', v_inserted_count, v_skipped_count;
END $$;
