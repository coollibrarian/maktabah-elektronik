-- ====================================================================
-- Maktabah Elektronik — DDC 600–609 (Teknologi Umum) (Bagian 01 dari 24)
-- Total Entri: 21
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
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '601'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '601',
            'Filsafat dan Teori Teknologi, Filsafat dan Teori Ilmu Terapan',
            NULL,
            '601 Filsafat dan Teori Teknologi, Filsafat dan Teori Ilmu Terapan',
            2,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '600' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknologi, Ilmu Terapan"}]'::jsonb,
            '[{"file":"Kelas 600-609.pdf","page":1,"raw_title":"601 Filsafat dan Teori Teknologi, Filsafat dan Teori Ilmu Terapan"}]'::jsonb,
            1,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '601 - 609'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '601 - 609',
            'Subdivisi Standar dari Teknologi',
            NULL,
            '601 - 609 Subdivisi Standar dari Teknologi',
            2,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '600' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'number_range',
            'verified',
            'pending',
            TRUE,
            FALSE,
            '[{"type":"group_header","text":"Teknologi, Ilmu Terapan"}]'::jsonb,
            '[{"file":"Kelas 600-609.pdf","page":1,"raw_title":"601 - 609 Subdivisi Standar dari Teknologi"}]'::jsonb,
            1,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '602'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '602',
            'Aneka Ragam tentang Teknologi, Aneka Ragam tentang Ilmu Terapan',
            NULL,
            '602 Aneka Ragam tentang Teknologi, Aneka Ragam tentang Ilmu Terapan',
            2,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '600' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknologi, Ilmu Terapan"}]'::jsonb,
            '[{"file":"Kelas 600-609.pdf","page":1,"raw_title":"602 Aneka Ragam tentang Teknologi, Aneka Ragam tentang Ilmu Terapan"}]'::jsonb,
            1,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '603'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '603',
            'Kamus Teknologi, Ensiklopedia Teknologi, Konkordans Teknologi',
            NULL,
            '603 Kamus Teknologi, Ensiklopedia Teknologi, Konkordans Teknologi',
            2,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '600' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknologi, Ilmu Terapan"},{"type":"note","text":"Kamus ilmu terapan, ensiklopedia ilmu terapan, konkordans ilmu terapan masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 600-609.pdf","page":1,"raw_title":"603 Kamus Teknologi, Ensiklopedia Teknologi, Konkordans Teknologi"}]'::jsonb,
            1,
            'Kamus ilmu terapan, ensiklopedia ilmu terapan, konkordans ilmu terapan masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '604.2'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '604.2',
            'Menggambar Teknik',
            NULL,
            '604.2 Menggambar Teknik',
            2,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '600' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknologi, Ilmu Terapan"},{"type":"note","text":"Gambar teknik, grafika teknik, ilustrasi teknik, drafting, draft teknik masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 600-609.pdf","page":1,"raw_title":"604.2 Menggambar Teknik"}]'::jsonb,
            1,
            'Gambar teknik, grafika teknik, ilustrasi teknik, drafting, draft teknik masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '604.7'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '604.7',
            'Teknologi Bahan Berbahaya',
            NULL,
            '604.7 Teknologi Bahan Berbahaya',
            2,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '600' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknologi, Ilmu Terapan"},{"type":"note","text":"Pengelolaan cairan dan gas yang mudah terbakar, bahan peledak, bahan beracun masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 600-609.pdf","page":1,"raw_title":"604.7 Teknologi Bahan Berbahaya"}]'::jsonb,
            1,
            'Pengelolaan cairan dan gas yang mudah terbakar, bahan peledak, bahan beracun masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '605'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '605',
            'Terbitan Berseri Teknologi, Terbitan Berkala Teknologi',
            NULL,
            '605 Terbitan Berseri Teknologi, Terbitan Berkala Teknologi',
            2,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '600' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknologi, Ilmu Terapan"},{"type":"note","text":"Majalah teknologi, jurnal teknologi, buletin teknologi masuk ke kelas ini."},{"type":"note","text":"Begitu juga majalah ilmu terapan, jurnal ilmu terapan, buletin ilmu terapan."}]'::jsonb,
            '[{"file":"Kelas 600-609.pdf","page":2,"raw_title":"605 Terbitan Berseri Teknologi, Terbitan Berkala Teknologi"}]'::jsonb,
            2,
            'Majalah teknologi, jurnal teknologi, buletin teknologi masuk ke kelas ini.
Begitu juga majalah ilmu terapan, jurnal ilmu terapan, buletin ilmu terapan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '606'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '606',
            'Organisasi dan Manajemen Teknologi, Organisasi dan Manajemen Ilmu Terapan',
            NULL,
            '606 Organisasi dan Manajemen Teknologi, Organisasi dan Manajemen Ilmu Terapan',
            2,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '600' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknologi, Ilmu Terapan"}]'::jsonb,
            '[{"file":"Kelas 600-609.pdf","page":2,"raw_title":"606 Organisasi dan Manajemen Teknologi, Organisasi dan Manajemen Ilmu Terapan"}]'::jsonb,
            2,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '607'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '607',
            'Pendidikan Teknologi, Pendidikan Ilmu Terapan, Pelatihan Teknologi, Pelatihan Ilmu Terapan',
            NULL,
            '607 Pendidikan Teknologi, Pendidikan Ilmu Terapan, Pelatihan Teknologi, Pelatihan Ilmu Terapan',
            2,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '600' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknologi, Ilmu Terapan"}]'::jsonb,
            '[{"file":"Kelas 600-609.pdf","page":2,"raw_title":"607 Pendidikan Teknologi, Pendidikan Ilmu Terapan, Pelatihan Teknologi, Pelatihan Ilmu Terapan"}]'::jsonb,
            2,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '608'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '608',
            'Inovasi, Penemuan, dan Paten',
            NULL,
            '608 Inovasi, Penemuan, dan Paten',
            2,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '600' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknologi, Ilmu Terapan"},{"type":"note","text":"Karya interdisipliner tentang paten masuk ke kelas ini."},{"type":"exclusion_note","text":"Jangan digunakan untuk penemu dan pemilik hak paten; kelaskan di 609.2."}]'::jsonb,
            '[{"file":"Kelas 600-609.pdf","page":3,"raw_title":"608 Inovasi, Penemuan, dan Paten"}]'::jsonb,
            3,
            'Karya interdisipliner tentang paten masuk ke kelas ini.
Jangan digunakan untuk penemu dan pemilik hak paten; kelaskan di 609.2.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '609'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '609',
            'Sejarah Teknologi dan Ilmu Terapan, Lokasi Geografis Tertentu Teknologi dan Ilmu Terapan',
            NULL,
            '609 Sejarah Teknologi dan Ilmu Terapan, Lokasi Geografis Tertentu Teknologi dan Ilmu Terapan',
            2,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '600' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknologi, Ilmu Terapan"},{"type":"note","text":"Tambahkan notasi dari Tabel 2 atau Tabel 2 Perluasan Wilayah Indonesia apabila diperlukan."},{"type":"example","text":"Contoh: teknologi dan ilmu terapan di Indonesia 609.598, sejarah teknologi dan ilmu terapan di Indonesia 609.598."}]'::jsonb,
            '[{"file":"Kelas 600-609.pdf","page":3,"raw_title":"609 Sejarah Teknologi dan Ilmu Terapan, Lokasi Geografis Tertentu Teknologi dan Ilmu Terapan"}]'::jsonb,
            3,
            'Tambahkan notasi dari Tabel 2 atau Tabel 2 Perluasan Wilayah Indonesia apabila diperlukan.
Contoh: teknologi dan ilmu terapan di Indonesia 609.598, sejarah teknologi dan ilmu terapan di Indonesia 609.598.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '602.5'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '602.5',
            'Direktori Teknologi, Direktori Ilmu Terapan',
            NULL,
            '602.5 Direktori Teknologi, Direktori Ilmu Terapan',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '602' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknologi, Ilmu Terapan"}]'::jsonb,
            '[{"file":"Kelas 600-609.pdf","page":1,"raw_title":"602.5 Direktori Teknologi, Direktori Ilmu Terapan"}]'::jsonb,
            1,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '607.2'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '607.2',
            'Riset Penelitian Teknologi, Riset Penelitian Ilmu Terapan',
            NULL,
            '607.2 Riset Penelitian Teknologi, Riset Penelitian Ilmu Terapan',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '607' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknologi, Ilmu Terapan"},{"type":"note","text":"Ekperimen teknologi, ekperimen ilmu terapan, percobaan teknologi, percobaan ilmu terapan masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 600-609.pdf","page":2,"raw_title":"607.2 Riset Penelitian Teknologi, Riset Penelitian Ilmu Terapan"}]'::jsonb,
            2,
            'Ekperimen teknologi, ekperimen ilmu terapan, percobaan teknologi, percobaan ilmu terapan masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '607.3'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '607.3',
            'Aspek Lain tentang Riset Penelitian Teknologi dan Ilmu Terapan',
            NULL,
            '607.3 Aspek Lain tentang Riset Penelitian Teknologi dan Ilmu Terapan',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '607' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknologi, Ilmu Terapan"},{"type":"note","text":"Tambahkan pada nomor dasar 607.3 dengan mengikuti angka 7 notasi 074 - 079 dari Tabel 1 ."},{"type":"example","text":"Contoh: pameran dan eksebisi teknologi dan ilmu terapan 607.34 (bukan 607.374)."}]'::jsonb,
            '[{"file":"Kelas 600-609.pdf","page":2,"raw_title":"607.3 Aspek Lain tentang Riset Penelitian Teknologi dan Ilmu Terapan"}]'::jsonb,
            2,
            'Tambahkan pada nomor dasar 607.3 dengan mengikuti angka 7 notasi 074 - 079 dari Tabel 1 .
Contoh: pameran dan eksebisi teknologi dan ilmu terapan 607.34 (bukan 607.374).'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '607.4 - 607.9'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '607.4 - 607.9',
            'Pendidikan dan Topik yang Berkaitan di Bidang Teknologi dan Ilmu Terapan di Lokasi Tertentu di Dunia Modern',
            NULL,
            '607.4 - 607.9 Pendidikan dan Topik yang Berkaitan di Bidang Teknologi dan Ilmu Terapan di Lokasi Tertentu di Dunia Modern',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '607' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'number_range',
            'verified',
            'pending',
            TRUE,
            FALSE,
            '[{"type":"group_header","text":"Teknologi, Ilmu Terapan"},{"type":"note","text":"Tambahkan pada nomor dasar 607 notasi 4 - 9 dari Tabel 2 ."},{"type":"example","text":"Contoh: pendidikan teknologi dan ilmu terapan di Jepang 607.52."}]'::jsonb,
            '[{"file":"Kelas 600-609.pdf","page":2,"raw_title":"607.4 - 607.9 Pendidikan dan Topik yang Berkaitan di Bidang Teknologi dan Ilmu Terapan di Lokasi Tertentu di Dunia Modern"}]'::jsonb,
            2,
            'Tambahkan pada nomor dasar 607 notasi 4 - 9 dari Tabel 2 .
Contoh: pendidikan teknologi dan ilmu terapan di Jepang 607.52.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '607.21 - 607.29'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '607.21 - 607.29',
            'Riset Penelitian Teknologi dan Ilmu Terapan di Lokasi Tertentu',
            NULL,
            '607.21 - 607.29 Riset Penelitian Teknologi dan Ilmu Terapan di Lokasi Tertentu',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '607' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'number_range',
            'verified',
            'pending',
            TRUE,
            FALSE,
            '[{"type":"group_header","text":"Teknologi, Ilmu Terapan"},{"type":"note","text":"Riset penelitian teknologi dan ilmu terapan di lokasi tertentu masuk ke kelas ini."},{"type":"note","text":"Tambahkan pada nomor dasar 607.2 notasi 1 - 9 dari Tabel 2 ."},{"type":"example","text":"Contoh: riset produksi di Cina Tiongkok 607.251."}]'::jsonb,
            '[{"file":"Kelas 600-609.pdf","page":2,"raw_title":"607.21 - 607.29 Riset Penelitian Teknologi dan Ilmu Terapan di Lokasi Tertentu"}]'::jsonb,
            2,
            'Riset penelitian teknologi dan ilmu terapan di lokasi tertentu masuk ke kelas ini.
Tambahkan pada nomor dasar 607.2 notasi 1 - 9 dari Tabel 2 .
Contoh: riset produksi di Cina Tiongkok 607.251.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '607.598'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '607.598',
            'Pendidikan Teknologi dan Topik yang Berkaitan di Bidang Teknologi dan Ilmu Terapan di Indonesia',
            NULL,
            '607.598 Pendidikan Teknologi dan Topik yang Berkaitan di Bidang Teknologi dan Ilmu Terapan di Indonesia',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '607' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknologi, Ilmu Terapan"},{"type":"note","text":"Tambahkan pada nomor dasar 607 notasi dari Tabel 2 Perluasan Wilayah Indonesia untuk lokasi yang lebih rinci."},{"type":"example","text":"Contoh: pendidikan teknologi dan ilmu terapan di kota Bandung 607.5982432."}]'::jsonb,
            '[{"file":"Kelas 600-609.pdf","page":3,"raw_title":"607.598 Pendidikan Teknologi dan Topik yang Berkaitan di Bidang Teknologi dan Ilmu Terapan di Indonesia"}]'::jsonb,
            3,
            'Tambahkan pada nomor dasar 607 notasi dari Tabel 2 Perluasan Wilayah Indonesia untuk lokasi yang lebih rinci.
Contoh: pendidikan teknologi dan ilmu terapan di kota Bandung 607.5982432.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '608.7'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '608.7',
            'Inovasi, Penemuan, dan Paten di Lokasi Tertentu',
            NULL,
            '608.7 Inovasi, Penemuan, dan Paten di Lokasi Tertentu',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '608' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknologi, Ilmu Terapan"},{"type":"note","text":"Tambahkan pada nomor dasar 608.7 notasi 01 - 9 Tabel 2 ."},{"type":"example","text":"Contoh: paten dari Brazil 608.781."}]'::jsonb,
            '[{"file":"Kelas 600-609.pdf","page":3,"raw_title":"608.7 Inovasi, Penemuan, dan Paten di Lokasi Tertentu"}]'::jsonb,
            3,
            'Tambahkan pada nomor dasar 608.7 notasi 01 - 9 Tabel 2 .
Contoh: paten dari Brazil 608.781.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '609.2'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '609.2',
            'Ahli Teknologi, Teknolog, Teknokrat, Penemu, Pemilik Hak Paten',
            NULL,
            '609.2 Ahli Teknologi, Teknolog, Teknokrat, Penemu, Pemilik Hak Paten',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '609' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknologi, Ilmu Terapan"},{"type":"note","text":"Nomor opsional: 926 biografi ahli teknologi, biografi teknokrat, biografi penemu, biografi pemilik hak paten."}]'::jsonb,
            '[{"file":"Kelas 600-609.pdf","page":3,"raw_title":"609.2 Ahli Teknologi, Teknolog, Teknokrat, Penemu, Pemilik Hak Paten"}]'::jsonb,
            3,
            'Nomor opsional: 926 biografi ahli teknologi, biografi teknokrat, biografi penemu, biografi pemilik hak paten.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '607.2598'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '607.2598',
            'Riset PenelitianTeknologi di Indonesia, Riset Penelitian Ilmu Terapan di Indonesia',
            NULL,
            '607.2598 Riset PenelitianTeknologi di Indonesia, Riset Penelitian Ilmu Terapan di Indonesia',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '607.2' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknologi, Ilmu Terapan"},{"type":"note","text":"Eksperimen teknologi di Indonesia, percobaan teknologi di Indonesia masuk ke kelas ini."},{"type":"note","text":"Tambahkan pada nomor dasar 607.2 notasi dari Tabel 2 Perluasan Wilayah Indonesia untuk lokasi yang lebih rinci."},{"type":"example","text":"Contoh: eksperimen teknologi di kota Semarang 607.25982652, percobaan teknologi di kota Surabaya 607.25982861."}]'::jsonb,
            '[{"file":"Kelas 600-609.pdf","page":2,"raw_title":"607.2598 Riset PenelitianTeknologi di Indonesia, Riset Penelitian Ilmu Terapan di Indonesia"}]'::jsonb,
            2,
            'Eksperimen teknologi di Indonesia, percobaan teknologi di Indonesia masuk ke kelas ini.
Tambahkan pada nomor dasar 607.2 notasi dari Tabel 2 Perluasan Wilayah Indonesia untuk lokasi yang lebih rinci.
Contoh: eksperimen teknologi di kota Semarang 607.25982652, percobaan teknologi di kota Surabaya 607.25982861.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '608.7598'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '608.7598',
            'Inovasi, Penemuan dan Paten dari Indonesia',
            NULL,
            '608.7598 Inovasi, Penemuan dan Paten dari Indonesia',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '608.7' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknologi, Ilmu Terapan"},{"type":"note","text":"Tambahkan pada nomor dasar 608.7 notasi dari Tabel 2 Perluasan Wilayah Indonesia untuk lokasi yang lebih rinci."},{"type":"example","text":"Contoh: inovasi, penemuan, dan paten dari kota Medan 608.75981211."}]'::jsonb,
            '[{"file":"Kelas 600-609.pdf","page":3,"raw_title":"608.7598 Inovasi, Penemuan dan Paten dari Indonesia"}]'::jsonb,
            3,
            'Tambahkan pada nomor dasar 608.7 notasi dari Tabel 2 Perluasan Wilayah Indonesia untuk lokasi yang lebih rinci.
Contoh: inovasi, penemuan, dan paten dari kota Medan 608.75981211.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    RAISE NOTICE 'DDC 600–609 (Teknologi Umum) Selesai: % baru dimasukkan, % dilewati.', v_inserted_count, v_skipped_count;
END $$;
