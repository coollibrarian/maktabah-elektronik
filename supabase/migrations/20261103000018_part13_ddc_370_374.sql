-- ====================================================================
-- Maktabah Elektronik — DDC 370–374 (Pendidikan Umum, Karakter, Kurikulum & Dewasa) (Bagian 13 dari 16)
-- Total Entri: 215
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
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '370'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '370',
            'Pendidikan, Ilmu Pendidikan, Ilmu Kependidikan, Edukasi, Ilmu Edukasi',
            NULL,
            '370 Pendidikan, Ilmu Pendidikan, Ilmu Kependidikan, Edukasi, Ilmu Edukasi',
            2,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '300' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Pendidikan"},{"type":"note","text":"Pendidikan dasar, pendidikan umum masuk ke kelas ini."},{"type":"exclusion_note","text":"Jangan digunakan untuk pendidikan di sekolah dasar; kelaskan di 372."}]'::jsonb,
            '[{"file":"Kelas 370-379.pdf","page":1,"raw_title":"370 Pendidikan, Ilmu Pendidikan, Ilmu Kependidikan, Edukasi, Ilmu Edukasi"}]'::jsonb,
            1,
            'Pendidikan dasar, pendidikan umum masuk ke kelas ini.
Jangan digunakan untuk pendidikan di sekolah dasar; kelaskan di 372.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '370.1'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '370.1',
            'Filsafat dan Teori Pendidikan',
            NULL,
            '370.1 Filsafat dan Teori Pendidikan',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '370' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Pendidikan"},{"type":"note","text":"Filsafat pendidikan, pendidikan umum masuk ke kelas ini."},{"type":"note","text":"Begitu juga pedagogi/pedagogik."},{"type":"note","text":"Pedagogi: ilmu tentang mendidik."},{"type":"exclusion_note","text":"Jangan digunakan untuk filsafat dan teori pendidikan dasar; kelaskan di 372.01."},{"type":"exclusion_note","text":"Jangan digunakan untuk filsafat dan teori pendidikan lanjutan; kelaskan di 373.01."},{"type":"exclusion_note","text":"Jangan digunakan untuk filsafat dan teori pendidikan untuk orang dewasa; kelaskan di 374.001."},{"type":"exclusion_note","text":"Jangan digunakan untuk filsafat dan teori pendidikan tinggi; kelaskan di 378.001."}]'::jsonb,
            '[{"file":"Kelas 370-379.pdf","page":1,"raw_title":"370.1 Filsafat dan Teori Pendidikan"}]'::jsonb,
            1,
            'Filsafat pendidikan, pendidikan umum masuk ke kelas ini.
Begitu juga pedagogi/pedagogik.
Pedagogi: ilmu tentang mendidik.
Jangan digunakan untuk filsafat dan teori pendidikan dasar; kelaskan di 372.01.
Jangan digunakan untuk filsafat dan teori pendidikan lanjutan; kelaskan di 373.01.
Jangan digunakan untuk filsafat dan teori pendidikan untuk orang dewasa; kelaskan di 374.001.
Jangan digunakan untuk filsafat dan teori pendidikan tinggi; kelaskan di 378.001.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '370.1 - 370.9'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '370.1 - 370.9',
            'Subdivisi Standar dari Pendidikan',
            NULL,
            '370.1 - 370.9 Subdivisi Standar dari Pendidikan',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '370' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'number_range',
            'verified',
            'pending',
            TRUE,
            FALSE,
            '[{"type":"group_header","text":"Pendidikan"}]'::jsonb,
            '[{"file":"Kelas 370-379.pdf","page":1,"raw_title":"370.1 - 370.9 Subdivisi Standar dari Pendidikan"}]'::jsonb,
            1,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '370.2'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '370.2',
            'Aneka Ragam tentang Pendidikan',
            NULL,
            '370.2 Aneka Ragam tentang Pendidikan',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '370' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Pendidikan"}]'::jsonb,
            '[{"file":"Kelas 370-379.pdf","page":3,"raw_title":"370.2 Aneka Ragam tentang Pendidikan"}]'::jsonb,
            3,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '370.3'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '370.3',
            'Kamus Pendidikan, Ensiklopedia Pendidikan, Konkordans Pendidikan',
            NULL,
            '370.3 Kamus Pendidikan, Ensiklopedia Pendidikan, Konkordans Pendidikan',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '370' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Pendidikan"}]'::jsonb,
            '[{"file":"Kelas 370-379.pdf","page":3,"raw_title":"370.3 Kamus Pendidikan, Ensiklopedia Pendidikan, Konkordans Pendidikan"}]'::jsonb,
            3,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '370.5'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '370.5',
            'Terbitan Berseri Pendidikan, Terbitan Berkala Pendidikan',
            NULL,
            '370.5 Terbitan Berseri Pendidikan, Terbitan Berkala Pendidikan',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '370' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Pendidikan"},{"type":"note","text":"Majalah pendidikan, jurnal pendidikan, buletin pendidikan masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 370-379.pdf","page":3,"raw_title":"370.5 Terbitan Berseri Pendidikan, Terbitan Berkala Pendidikan"}]'::jsonb,
            3,
            'Majalah pendidikan, jurnal pendidikan, buletin pendidikan masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '370.6'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '370.6',
            'Organisasi dan Manajemen Pendidikan',
            NULL,
            '370.6 Organisasi dan Manajemen Pendidikan',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '370' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Pendidikan"},{"type":"note","text":"Organisasi pendidikan, manajemen pendidikan masuk ke kelas ini."},{"type":"exclusion_note","text":"Jangan digunakan untuk manajemen sekolah; kelaskan di 371.2."}]'::jsonb,
            '[{"file":"Kelas 370-379.pdf","page":3,"raw_title":"370.6 Organisasi dan Manajemen Pendidikan"}]'::jsonb,
            3,
            'Organisasi pendidikan, manajemen pendidikan masuk ke kelas ini.
Jangan digunakan untuk manajemen sekolah; kelaskan di 371.2.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '370.7'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '370.7',
            'Pendidikan Ilmu Kependidikan, Pelatihan Ilmu Kependidikan',
            NULL,
            '370.7 Pendidikan Ilmu Kependidikan, Pelatihan Ilmu Kependidikan',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '370' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Pendidikan"},{"type":"note","text":"Pelatihan mengajar, pendidikan guru, pelatihan guru, pelatihan untuk pendidik masuk ke kelas ini."},{"type":"exclusion_note","text":"Jangan digunakan untuk karya komprehensif tentang guru; kelaskan di 371.1."}]'::jsonb,
            '[{"file":"Kelas 370-379.pdf","page":3,"raw_title":"370.7 Pendidikan Ilmu Kependidikan, Pelatihan Ilmu Kependidikan"}]'::jsonb,
            3,
            'Pelatihan mengajar, pendidikan guru, pelatihan guru, pelatihan untuk pendidik masuk ke kelas ini.
Jangan digunakan untuk karya komprehensif tentang guru; kelaskan di 371.1.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '370.8'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '370.8',
            'Manusia Dalam Pendidikan, Diskriminasi Dalam Pendidikan',
            NULL,
            '370.8 Manusia Dalam Pendidikan, Diskriminasi Dalam Pendidikan',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '370' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Pendidikan"}]'::jsonb,
            '[{"file":"Kelas 370-379.pdf","page":3,"raw_title":"370.8 Manusia Dalam Pendidikan, Diskriminasi Dalam Pendidikan"}]'::jsonb,
            3,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '370.9'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '370.9',
            'Sejarah Pendidikan, Lokasi Geografis Tertentu Pendidikan',
            NULL,
            '370.9 Sejarah Pendidikan, Lokasi Geografis Tertentu Pendidikan',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '370' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Pendidikan"},{"type":"note","text":"Pendidikan komparatif, perbandingan pendidikan masuk ke kelas ini."},{"type":"note","text":"Tambahkan notasi dari Tabel 2 atau Tabel 2 Perluasan Wilayah Indonesia apabila diperlukan."},{"type":"example","text":"Contoh: kependidikan di Indonesia 370.9598, sejarah pendidikan di indonesia 370.9598."}]'::jsonb,
            '[{"file":"Kelas 370-379.pdf","page":4,"raw_title":"370.9 Sejarah Pendidikan, Lokasi Geografis Tertentu Pendidikan"}]'::jsonb,
            4,
            'Pendidikan komparatif, perbandingan pendidikan masuk ke kelas ini.
Tambahkan notasi dari Tabel 2 atau Tabel 2 Perluasan Wilayah Indonesia apabila diperlukan.
Contoh: kependidikan di Indonesia 370.9598, sejarah pendidikan di indonesia 370.9598.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '371'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '371',
            'Institusi Pendidikan, Sekolah dan Aktifitasnya',
            NULL,
            '371 Institusi Pendidikan, Sekolah dan Aktifitasnya',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '370' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Pendidikan"},{"type":"note","text":"Karya komprehensif tentang sekolah dan institusi pendidikan masuk ke kelas ini."},{"type":"note","text":"Begitu juga lembaga pendidikan, kebijakan sekolah."}]'::jsonb,
            '[{"file":"Kelas 370-379.pdf","page":4,"raw_title":"371 Institusi Pendidikan, Sekolah dan Aktifitasnya"}]'::jsonb,
            4,
            'Karya komprehensif tentang sekolah dan institusi pendidikan masuk ke kelas ini.
Begitu juga lembaga pendidikan, kebijakan sekolah.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '372'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '372',
            'Pendidikan Dasar',
            NULL,
            '372 Pendidikan Dasar',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '370' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Pendidikan"},{"type":"note","text":"Sekolah dasar/SD masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 370-379.pdf","page":17,"raw_title":"372 Pendidikan Dasar"}]'::jsonb,
            17,
            'Sekolah dasar/SD masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '373'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '373',
            'Pendidikan Lanjutan, Pendidikan Menengah, Sekolah Lanjutan',
            NULL,
            '373 Pendidikan Lanjutan, Pendidikan Menengah, Sekolah Lanjutan',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '370' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Pendidikan"},{"type":"note","text":"Organisasi dan manajemen pendidikan sekolah lanjutan, organisasi dan manajemen pendidikan sekolah menengah masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 370-379.pdf","page":22,"raw_title":"373 Pendidikan Lanjutan, Pendidikan Menengah, Sekolah Lanjutan"}]'::jsonb,
            22,
            'Organisasi dan manajemen pendidikan sekolah lanjutan, organisasi dan manajemen pendidikan sekolah menengah masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '374'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '374',
            'Pendidikan untuk Orang Dewasa',
            NULL,
            '374 Pendidikan untuk Orang Dewasa',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '370' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Pendidikan"},{"type":"note","text":"Organisasi dan manajemen pendidikan untuk orang dewasa masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 370-379.pdf","page":24,"raw_title":"374 Pendidikan untuk Orang Dewasa"}]'::jsonb,
            24,
            'Organisasi dan manajemen pendidikan untuk orang dewasa masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '370.12'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '370.12',
            'Pendidikan Idealisme, Pragmatisme, Realisme',
            NULL,
            '370.12 Pendidikan Idealisme, Pragmatisme, Realisme',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '370.1' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Pendidikan"}]'::jsonb,
            '[{"file":"Kelas 370-379.pdf","page":2,"raw_title":"370.12 Pendidikan Idealisme, Pragmatisme, Realisme"}]'::jsonb,
            2,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '370.13'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '370.13',
            'Nilai Pendidikan',
            NULL,
            '370.13 Nilai Pendidikan',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '370.1' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Pendidikan"},{"type":"exclusion_note","text":"Jangan digunakan untuk penilaian tes pendidikan; kelaskan di 371.262."}]'::jsonb,
            '[{"file":"Kelas 370-379.pdf","page":2,"raw_title":"370.13 Nilai Pendidikan"}]'::jsonb,
            2,
            'Jangan digunakan untuk penilaian tes pendidikan; kelaskan di 371.262.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '370.14'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '370.14',
            'Komunikasi Pendidikan',
            NULL,
            '370.14 Komunikasi Pendidikan',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '370.1' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Pendidikan"},{"type":"note","text":"Komunikasi kependidikan masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 370-379.pdf","page":2,"raw_title":"370.14 Komunikasi Pendidikan"}]'::jsonb,
            2,
            'Komunikasi kependidikan masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '370.15'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '370.15',
            'Psikologi Pendidikan',
            NULL,
            '370.15 Psikologi Pendidikan',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '370.1' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Pendidikan"},{"type":"note","text":"Psikologi pengajaran, psikologi pembelajaran, psikologi kependidikan masuk ke kelas ini."},{"type":"note","text":"Begitu juga kritik pedagogi, pendidikan untuk demokrasi, pendidikan populer, pendidikan transformasi sosioekonomi, pendidikan sosial."}]'::jsonb,
            '[{"file":"Kelas 370-379.pdf","page":2,"raw_title":"370.15 Psikologi Pendidikan"}]'::jsonb,
            2,
            'Psikologi pengajaran, psikologi pembelajaran, psikologi kependidikan masuk ke kelas ini.
Begitu juga kritik pedagogi, pendidikan untuk demokrasi, pendidikan populer, pendidikan transformasi sosioekonomi, pendidikan sosial.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '370.21'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '370.21',
            'Statistik Pendidikan',
            NULL,
            '370.21 Statistik Pendidikan',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '370.2' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Pendidikan"}]'::jsonb,
            '[{"file":"Kelas 370-379.pdf","page":3,"raw_title":"370.21 Statistik Pendidikan"}]'::jsonb,
            3,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '370.25'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '370.25',
            'Direktori Pendidikan',
            NULL,
            '370.25 Direktori Pendidikan',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '370.2' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Pendidikan"}]'::jsonb,
            '[{"file":"Kelas 370-379.pdf","page":3,"raw_title":"370.25 Direktori Pendidikan"}]'::jsonb,
            3,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '370.28'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '370.28',
            'Teknik dan Prosedur Penunjang Pendidikan',
            NULL,
            '370.28 Teknik dan Prosedur Penunjang Pendidikan',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '370.2' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Pendidikan"}]'::jsonb,
            '[{"file":"Kelas 370-379.pdf","page":3,"raw_title":"370.28 Teknik dan Prosedur Penunjang Pendidikan"}]'::jsonb,
            3,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '370.72'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '370.72',
            'Riset Penelitian Ilmu Pendidikan, Riset Penelitian Pendidikan',
            NULL,
            '370.72 Riset Penelitian Ilmu Pendidikan, Riset Penelitian Pendidikan',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '370.7' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Pendidikan"},{"type":"note","text":"Eksperimen ilmu pendidikan, eksperimen pendidikan masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 370-379.pdf","page":3,"raw_title":"370.72 Riset Penelitian Ilmu Pendidikan, Riset Penelitian Pendidikan"}]'::jsonb,
            3,
            'Eksperimen ilmu pendidikan, eksperimen pendidikan masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '370.92'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '370.92',
            'Ahli Pendidikan, Tokoh Pendidikan',
            NULL,
            '370.92 Ahli Pendidikan, Tokoh Pendidikan',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '370.9' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Pendidikan"},{"type":"note","text":"Nomor opsional: 923.7 biografi ahli pendidikan, biografi tokoh pendidikan."},{"type":"note","text":"Sekolah dan Aktifitasnya"}]'::jsonb,
            '[{"file":"Kelas 370-379.pdf","page":4,"raw_title":"370.92 Ahli Pendidikan, Tokoh Pendidikan"}]'::jsonb,
            4,
            'Nomor opsional: 923.7 biografi ahli pendidikan, biografi tokoh pendidikan.
Sekolah dan Aktifitasnya'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '370.111'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '370.111',
            'Pendidikan Fundamental',
            NULL,
            '370.111 Pendidikan Fundamental',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '370.1' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Pendidikan"},{"type":"note","text":"Pendidikan pengganti masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 370-379.pdf","page":1,"raw_title":"370.111 Pendidikan Fundamental"}]'::jsonb,
            1,
            'Pendidikan pengganti masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '370.112'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '370.112',
            'Pendidikan Humanistik',
            NULL,
            '370.112 Pendidikan Humanistik',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '370.1' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Pendidikan"}]'::jsonb,
            '[{"file":"Kelas 370-379.pdf","page":1,"raw_title":"370.112 Pendidikan Humanistik"}]'::jsonb,
            1,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '370.113'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '370.113',
            'Pendidikan Karir, Pendidikan Profesi',
            NULL,
            '370.113 Pendidikan Karir, Pendidikan Profesi',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '370.1' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Pendidikan"}]'::jsonb,
            '[{"file":"Kelas 370-379.pdf","page":1,"raw_title":"370.113 Pendidikan Karir, Pendidikan Profesi"}]'::jsonb,
            1,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '370.114'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '370.114',
            'Etika Pendidikan, Pendidikan Karakter',
            NULL,
            '370.114 Etika Pendidikan, Pendidikan Karakter',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '370.1' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Pendidikan"},{"type":"note","text":"Pendidikan moral, pendidikan nilai-nilai masuk ke kelas ini."},{"type":"exclusion_note","text":"Jangan digunakan untuk nilai pendidikan; kelaskan di 370.13."},{"type":"exclusion_note","text":"Jangan digunakan untuk penilaian tes pendidikan; kelaskan di 371.262."}]'::jsonb,
            '[{"file":"Kelas 370-379.pdf","page":2,"raw_title":"370.114 Etika Pendidikan, Pendidikan Karakter"}]'::jsonb,
            2,
            'Pendidikan moral, pendidikan nilai-nilai masuk ke kelas ini.
Jangan digunakan untuk nilai pendidikan; kelaskan di 370.13.
Jangan digunakan untuk penilaian tes pendidikan; kelaskan di 371.262.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '370.115'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '370.115',
            'Pendidikan Tanggung Jawab Sosial, Pendidikan Kesadaran Sosial',
            NULL,
            '370.115 Pendidikan Tanggung Jawab Sosial, Pendidikan Kesadaran Sosial',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '370.1' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Pendidikan"}]'::jsonb,
            '[{"file":"Kelas 370-379.pdf","page":2,"raw_title":"370.115 Pendidikan Tanggung Jawab Sosial, Pendidikan Kesadaran Sosial"}]'::jsonb,
            2,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '370.116'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '370.116',
            'Pertukaran Pendidikan, Studi Asing',
            NULL,
            '370.116 Pertukaran Pendidikan, Studi Asing',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '370.1' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Pendidikan"},{"type":"note","text":"Pertukaran pelajar, pertukaran guru masuk ke kelas ini."},{"type":"exclusion_note","text":"Jangan digunakan untuk karya komprehensif tentang guru; kelaskan di 371.1."}]'::jsonb,
            '[{"file":"Kelas 370-379.pdf","page":2,"raw_title":"370.116 Pertukaran Pendidikan, Studi Asing"}]'::jsonb,
            2,
            'Pertukaran pelajar, pertukaran guru masuk ke kelas ini.
Jangan digunakan untuk karya komprehensif tentang guru; kelaskan di 371.1.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '370.117'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '370.117',
            'Pendidikan Multikultural, Pendidikan Bilingual',
            NULL,
            '370.117 Pendidikan Multikultural, Pendidikan Bilingual',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '370.1' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Pendidikan"}]'::jsonb,
            '[{"file":"Kelas 370-379.pdf","page":2,"raw_title":"370.117 Pendidikan Multikultural, Pendidikan Bilingual"}]'::jsonb,
            2,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '371.001'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '371.001',
            'Filsafat dan Teori Sekolah',
            NULL,
            '371.001 Filsafat dan Teori Sekolah',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '371' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Pendidikan"}]'::jsonb,
            '[{"file":"Kelas 370-379.pdf","page":4,"raw_title":"371.001 Filsafat dan Teori Sekolah"}]'::jsonb,
            4,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '371.01'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '371.01',
            'Sekolah Negeri',
            NULL,
            '371.01 Sekolah Negeri',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '371' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Pendidikan"}]'::jsonb,
            '[{"file":"Kelas 370-379.pdf","page":5,"raw_title":"371.01 Sekolah Negeri"}]'::jsonb,
            5,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '371.1'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '371.1',
            'Guru dan Aktivitas Pembelajaran',
            NULL,
            '371.1 Guru dan Aktivitas Pembelajaran',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '371' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Pendidikan"},{"type":"note","text":"Guru dan aktivitas pembelajaran atau untuk guru saja masuk ke kelas ini."},{"type":"note","text":"Karya komprehensif tentang guru masuk ke kelas ini."},{"type":"note","text":"Begitu juga ahli pendidikan, tenaga pendidik, tenaga pengajar."},{"type":"exclusion_note","text":"Jangan digunakan untuk staf administrasi sekolah; kelaskan di 371.201."},{"type":"exclusion_note","text":"Jangan digunakan untuk kepala sekolah; kelaskan di 371.2012."}]'::jsonb,
            '[{"file":"Kelas 370-379.pdf","page":6,"raw_title":"371.1 Guru dan Aktivitas Pembelajaran"}]'::jsonb,
            6,
            'Guru dan aktivitas pembelajaran atau untuk guru saja masuk ke kelas ini.
Karya komprehensif tentang guru masuk ke kelas ini.
Begitu juga ahli pendidikan, tenaga pendidik, tenaga pengajar.
Jangan digunakan untuk staf administrasi sekolah; kelaskan di 371.201.
Jangan digunakan untuk kepala sekolah; kelaskan di 371.2012.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '371.001 - 371.009'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '371.001 - 371.009',
            'Subdivisi Standar dari Sekolah dan Aktifitasnya',
            NULL,
            '371.001 - 371.009 Subdivisi Standar dari Sekolah dan Aktifitasnya',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '371' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'number_range',
            'verified',
            'pending',
            TRUE,
            FALSE,
            '[{"type":"group_header","text":"Pendidikan"}]'::jsonb,
            '[{"file":"Kelas 370-379.pdf","page":4,"raw_title":"371.001 - 371.009 Subdivisi Standar dari Sekolah dan Aktifitasnya"}]'::jsonb,
            4,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '371.02'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '371.02',
            'Sekolah Swasta',
            NULL,
            '371.02 Sekolah Swasta',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '371' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Pendidikan"}]'::jsonb,
            '[{"file":"Kelas 370-379.pdf","page":5,"raw_title":"371.02 Sekolah Swasta"}]'::jsonb,
            5,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '371.2'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '371.2',
            'Administrasi Sekolah, Manajemen Sekolah',
            NULL,
            '371.2 Administrasi Sekolah, Manajemen Sekolah',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '371' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Pendidikan"},{"type":"note","text":"Tata usaha sekolah, administrasi pendidikan masuk ke kelas ini."},{"type":"note","text":"Begitu juga peraturan sekolah."}]'::jsonb,
            '[{"file":"Kelas 370-379.pdf","page":7,"raw_title":"371.2 Administrasi Sekolah, Manajemen Sekolah"}]'::jsonb,
            7,
            'Tata usaha sekolah, administrasi pendidikan masuk ke kelas ini.
Begitu juga peraturan sekolah.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '371.03'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '371.03',
            'Sekolah Komunitas',
            NULL,
            '371.03 Sekolah Komunitas',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '371' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Pendidikan"}]'::jsonb,
            '[{"file":"Kelas 370-379.pdf","page":5,"raw_title":"371.03 Sekolah Komunitas"}]'::jsonb,
            5,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '371.3'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '371.3',
            'Metode Pembelajaran, Metode Pengajaran, Metode Pendidikan, Strategi Pembelajaran, Strategi Pengajaran, Strategi',
            NULL,
            '371.3 Metode Pembelajaran, Metode Pengajaran, Metode Pendidikan, Strategi Pembelajaran, Strategi Pengajaran, Strategi',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '371' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Pendidikan"},{"type":"note","text":"Pendidikan"},{"type":"note","text":"Teknik pengajaran di dalam kelas, teknik pembelajaran di kelas, teknik kelas kerja bangku, bangku kerja kelas, metode belajar mengajar"},{"type":"note","text":"masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 370-379.pdf","page":10,"raw_title":"371.3 Metode Pembelajaran, Metode Pengajaran, Metode Pendidikan, Strategi Pembelajaran, Strategi Pengajaran, Strategi"}]'::jsonb,
            10,
            'Pendidikan
Teknik pengajaran di dalam kelas, teknik pembelajaran di kelas, teknik kelas kerja bangku, bangku kerja kelas, metode belajar mengajar
masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '371.04'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '371.04',
            'Sekolah Alternatif',
            NULL,
            '371.04 Sekolah Alternatif',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '371' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Pendidikan"},{"type":"note","text":"Sekolah gratis, sekolah alam masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 370-379.pdf","page":5,"raw_title":"371.04 Sekolah Alternatif"}]'::jsonb,
            5,
            'Sekolah gratis, sekolah alam masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '371.4'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '371.4',
            'Pendidikan Konseling, Bimbingan Murid, Penyuluhan Murid',
            NULL,
            '371.4 Pendidikan Konseling, Bimbingan Murid, Penyuluhan Murid',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '371' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Pendidikan"},{"type":"note","text":"Bimbingan siswa, penyuluhan siswa masuk ke kelas ini."},{"type":"note","text":"Begitu juga layanan pribadi murid, layanan pribadi siswa, konseling sekolah."},{"type":"exclusion_note","text":"Jangan digunakan untuk karya komprehensif tentang murid; kelaskan di 371.8."}]'::jsonb,
            '[{"file":"Kelas 370-379.pdf","page":13,"raw_title":"371.4 Pendidikan Konseling, Bimbingan Murid, Penyuluhan Murid"}]'::jsonb,
            13,
            'Bimbingan siswa, penyuluhan siswa masuk ke kelas ini.
Begitu juga layanan pribadi murid, layanan pribadi siswa, konseling sekolah.
Jangan digunakan untuk karya komprehensif tentang murid; kelaskan di 371.8.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '371.005'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '371.005',
            'Terbitan Berseri Sekolah, Terbitan Berkala Sekolah',
            NULL,
            '371.005 Terbitan Berseri Sekolah, Terbitan Berkala Sekolah',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '371' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Pendidikan"},{"type":"note","text":"Majalah sekolah, jurnal sekolah, buletin sekolah masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 370-379.pdf","page":4,"raw_title":"371.005 Terbitan Berseri Sekolah, Terbitan Berkala Sekolah"}]'::jsonb,
            4,
            'Majalah sekolah, jurnal sekolah, buletin sekolah masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '371.5'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '371.5',
            'Disiplin Sekolah dan Aktivitas yang Berkaitan',
            NULL,
            '371.5 Disiplin Sekolah dan Aktivitas yang Berkaitan',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '371' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Pendidikan"}]'::jsonb,
            '[{"file":"Kelas 370-379.pdf","page":13,"raw_title":"371.5 Disiplin Sekolah dan Aktivitas yang Berkaitan"}]'::jsonb,
            13,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '371.006'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '371.006',
            'Organisasi Sekolah',
            NULL,
            '371.006 Organisasi Sekolah',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '371' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Pendidikan"},{"type":"exclusion_note","text":"Jangan digunakan untuk manajemen sekolah; kelaskan di 371.2."},{"type":"exclusion_note","text":"Jangan digunakan untuk organisasi siswa sekolah; kelaskan di 371.83."}]'::jsonb,
            '[{"file":"Kelas 370-379.pdf","page":4,"raw_title":"371.006 Organisasi Sekolah"}]'::jsonb,
            4,
            'Jangan digunakan untuk manajemen sekolah; kelaskan di 371.2.
Jangan digunakan untuk organisasi siswa sekolah; kelaskan di 371.83.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '371.6'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '371.6',
            'Bangunan Fisik Sekolah, Fasilitas Sekolah, Gedung Sekolah',
            NULL,
            '371.6 Bangunan Fisik Sekolah, Fasilitas Sekolah, Gedung Sekolah',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '371' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Pendidikan"},{"type":"note","text":"Manajemen bangunan fisik sekolah, manajemen fasilitas sekolah masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 370-379.pdf","page":14,"raw_title":"371.6 Bangunan Fisik Sekolah, Fasilitas Sekolah, Gedung Sekolah"}]'::jsonb,
            14,
            'Manajemen bangunan fisik sekolah, manajemen fasilitas sekolah masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '371.07'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '371.07',
            'Sekolah Keagamaan',
            NULL,
            '371.07 Sekolah Keagamaan',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '371' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Pendidikan"},{"type":"note","text":"Tambahkan pada nomor dasar 371.07 dengan mengikuti angka 29 dalam 292 - 299."},{"type":"example","text":"Contoh: sekolah Islam 371.077 (bukan 371.07297)."}]'::jsonb,
            '[{"file":"Kelas 370-379.pdf","page":5,"raw_title":"371.07 Sekolah Keagamaan"}]'::jsonb,
            5,
            'Tambahkan pada nomor dasar 371.07 dengan mengikuti angka 29 dalam 292 - 299.
Contoh: sekolah Islam 371.077 (bukan 371.07297).'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '371.7'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '371.7',
            'Kesejahteraan Murid, Kesejahteraan Siswa',
            NULL,
            '371.7 Kesejahteraan Murid, Kesejahteraan Siswa',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '371' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Pendidikan"},{"type":"note","text":"Layanan kesejahteraan sekolah masuk ke kelas ini."},{"type":"exclusion_note","text":"Jangan digunakan untuk karya komprehensif tentang murid; kelaskan di 371.8."}]'::jsonb,
            '[{"file":"Kelas 370-379.pdf","page":15,"raw_title":"371.7 Kesejahteraan Murid, Kesejahteraan Siswa"}]'::jsonb,
            15,
            'Layanan kesejahteraan sekolah masuk ke kelas ini.
Jangan digunakan untuk karya komprehensif tentang murid; kelaskan di 371.8.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '371.8'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '371.8',
            'Anak Didik, Murid, Siswa, Pelajar',
            NULL,
            '371.8 Anak Didik, Murid, Siswa, Pelajar',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '371' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Pendidikan"},{"type":"note","text":"Karya komprehensif tentang murid sekolah masuk ke kelas ini."},{"type":"note","text":"Begitu juga reuni sekolah, kehidupan murid, kegiatan ekstrakulikuler."}]'::jsonb,
            '[{"file":"Kelas 370-379.pdf","page":15,"raw_title":"371.8 Anak Didik, Murid, Siswa, Pelajar"}]'::jsonb,
            15,
            'Karya komprehensif tentang murid sekolah masuk ke kelas ini.
Begitu juga reuni sekolah, kehidupan murid, kegiatan ekstrakulikuler.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '371.009'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '371.009',
            'Sejarah Sekolah, Lokasi Geografis Tertentu Sekolah',
            NULL,
            '371.009 Sejarah Sekolah, Lokasi Geografis Tertentu Sekolah',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '371' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Pendidikan"},{"type":"note","text":"Lembaga pendidikan, sejarah lembaga pendidikan masuk ke kelas ini."},{"type":"note","text":"Tambahkan notasi dari Tabel 2 atau Tabel 2 Perluasan Wilayah Indonesia apabila diperlukan."},{"type":"example","text":"Contoh: lembaga pendidikan di Indonesia 371.009598, sejarah sekolah di indonesia 371.009598, sejarah sekolah di Surabaya"},{"type":"note","text":"371.0095982861."},{"type":"note","text":"Jenis Sekolah"}]'::jsonb,
            '[{"file":"Kelas 370-379.pdf","page":4,"raw_title":"371.009 Sejarah Sekolah, Lokasi Geografis Tertentu Sekolah"}]'::jsonb,
            4,
            'Lembaga pendidikan, sejarah lembaga pendidikan masuk ke kelas ini.
Tambahkan notasi dari Tabel 2 atau Tabel 2 Perluasan Wilayah Indonesia apabila diperlukan.
Contoh: lembaga pendidikan di Indonesia 371.009598, sejarah sekolah di indonesia 371.009598, sejarah sekolah di Surabaya
371.0095982861.
Jenis Sekolah'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '371.9'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '371.9',
            'Pendidikan Khusus, Pendidikan Luar Biasa, Pendidikan Inklusif, Pendidikan Inklusi',
            NULL,
            '371.9 Pendidikan Khusus, Pendidikan Luar Biasa, Pendidikan Inklusif, Pendidikan Inklusi',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '371' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Pendidikan"},{"type":"note","text":"Pendidikan untuk anak berkebutuhan khusus, sekolah untuk anak berkebutuhan khusus masuk ke kelas ini."},{"type":"note","text":"Begitu juga aktivitas sekolah untuk pendidikan luar biasa."}]'::jsonb,
            '[{"file":"Kelas 370-379.pdf","page":16,"raw_title":"371.9 Pendidikan Khusus, Pendidikan Luar Biasa, Pendidikan Inklusif, Pendidikan Inklusi"}]'::jsonb,
            16,
            'Pendidikan untuk anak berkebutuhan khusus, sekolah untuk anak berkebutuhan khusus masuk ke kelas ini.
Begitu juga aktivitas sekolah untuk pendidikan luar biasa.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '371.0025'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '371.0025',
            'Direktori Sekolah',
            NULL,
            '371.0025 Direktori Sekolah',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '371' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Pendidikan"}]'::jsonb,
            '[{"file":"Kelas 370-379.pdf","page":4,"raw_title":"371.0025 Direktori Sekolah"}]'::jsonb,
            4,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '371.821 - 371.829'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '371.821 - 371.829',
            'Subdivisi Pendidikan untuk Murid Tertentu',
            NULL,
            '371.821 - 371.829 Subdivisi Pendidikan untuk Murid Tertentu',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '371' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'number_range',
            'verified',
            'pending',
            TRUE,
            FALSE,
            '[{"type":"group_header","text":"Pendidikan"},{"type":"note","text":"Tambahkan pada nomor dasar 371.82 dengan mengikuti angka 08 notasi 081 - 089 dari Tabel 1 ."},{"type":"example","text":"Contoh: pendidikan untuk kaum perempuan dan wanita 371.822 (bukan 371.82082), pendidikan untuk anak dan remaja 371.823 (bukan"},{"type":"note","text":"371.82083)."},{"type":"exclusion_note","text":"Jangan digunakan untuk pendidikan untuk siswa dari etnis dan kebangsaan tertentu; kelaskan pada nomor 371.829."}]'::jsonb,
            '[{"file":"Kelas 370-379.pdf","page":16,"raw_title":"371.821 - 371.829 Subdivisi Pendidikan untuk Murid Tertentu"}]'::jsonb,
            16,
            'Tambahkan pada nomor dasar 371.82 dengan mengikuti angka 08 notasi 081 - 089 dari Tabel 1 .
Contoh: pendidikan untuk kaum perempuan dan wanita 371.822 (bukan 371.82082), pendidikan untuk anak dan remaja 371.823 (bukan
371.82083).
Jangan digunakan untuk pendidikan untuk siswa dari etnis dan kebangsaan tertentu; kelaskan pada nomor 371.829.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '371.2191 - 371.2199'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '371.2191 - 371.2199',
            'Pendaftaran Sekolah di Lokasi Tertentu',
            NULL,
            '371.2191 - 371.2199 Pendaftaran Sekolah di Lokasi Tertentu',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '371' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'number_range',
            'verified',
            'pending',
            TRUE,
            FALSE,
            '[{"type":"group_header","text":"Pendidikan"},{"type":"note","text":"Tambahkan pada nomor dasar 371.219 notasi 1 - 9 dari Tabel 2 ."},{"type":"example","text":"Contoh: pendaftaran sekolah di Rusia 371.21947."}]'::jsonb,
            '[{"file":"Kelas 370-379.pdf","page":8,"raw_title":"371.2191 - 371.2199 Pendaftaran Sekolah di Lokasi Tertentu"}]'::jsonb,
            8,
            'Tambahkan pada nomor dasar 371.219 notasi 1 - 9 dari Tabel 2 .
Contoh: pendaftaran sekolah di Rusia 371.21947.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '372.01'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '372.01',
            'Filsafat dan Teori Pendidikan Dasar',
            NULL,
            '372.01 Filsafat dan Teori Pendidikan Dasar',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '372' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Pendidikan"},{"type":"note","text":"Pendidikan dasar untuk objek tertentu masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 370-379.pdf","page":17,"raw_title":"372.01 Filsafat dan Teori Pendidikan Dasar"}]'::jsonb,
            17,
            'Pendidikan dasar untuk objek tertentu masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '372.1'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '372.1',
            'Organisasi dan Aktivitas pada Pendidikan Dasar',
            NULL,
            '372.1 Organisasi dan Aktivitas pada Pendidikan Dasar',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '372' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Pendidikan"}]'::jsonb,
            '[{"file":"Kelas 370-379.pdf","page":18,"raw_title":"372.1 Organisasi dan Aktivitas pada Pendidikan Dasar"}]'::jsonb,
            18,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '372.01 - 372.08'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '372.01 - 372.08',
            'Subdivisi Standar dari Pendidikan Dasar',
            NULL,
            '372.01 - 372.08 Subdivisi Standar dari Pendidikan Dasar',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '372' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'number_range',
            'verified',
            'pending',
            TRUE,
            FALSE,
            '[{"type":"group_header","text":"Pendidikan"}]'::jsonb,
            '[{"file":"Kelas 370-379.pdf","page":17,"raw_title":"372.01 - 372.08 Subdivisi Standar dari Pendidikan Dasar"}]'::jsonb,
            17,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '372.2'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '372.2',
            'Tingkatan Tertentu dalam Pendidikan Dasar',
            NULL,
            '372.2 Tingkatan Tertentu dalam Pendidikan Dasar',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '372' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Pendidikan"}]'::jsonb,
            '[{"file":"Kelas 370-379.pdf","page":18,"raw_title":"372.2 Tingkatan Tertentu dalam Pendidikan Dasar"}]'::jsonb,
            18,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '372.3'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '372.3',
            'Ilmu Pengetahuan untuk Pendidikan Dasar',
            NULL,
            '372.3 Ilmu Pengetahuan untuk Pendidikan Dasar',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '372' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Pendidikan"}]'::jsonb,
            '[{"file":"Kelas 370-379.pdf","page":19,"raw_title":"372.3 Ilmu Pengetahuan untuk Pendidikan Dasar"}]'::jsonb,
            19,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '372.4'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '372.4',
            'Belajar Membaca untuk Pendidikan Dasar',
            NULL,
            '372.4 Belajar Membaca untuk Pendidikan Dasar',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '372' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Pendidikan"},{"type":"note","text":"Bimbingan membaca untuk pendidikan dasar masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 370-379.pdf","page":19,"raw_title":"372.4 Belajar Membaca untuk Pendidikan Dasar"}]'::jsonb,
            19,
            'Bimbingan membaca untuk pendidikan dasar masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '372.05'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '372.05',
            'Terbitan Berseri Pendidikan Dasar, Terbitan Berkala Pendidikan Dasar',
            NULL,
            '372.05 Terbitan Berseri Pendidikan Dasar, Terbitan Berkala Pendidikan Dasar',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '372' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Pendidikan"},{"type":"note","text":"Majalah pendidikan dasar, jurnal pendidikan dasar, buletin pendidikan dasar masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 370-379.pdf","page":18,"raw_title":"372.05 Terbitan Berseri Pendidikan Dasar, Terbitan Berkala Pendidikan Dasar"}]'::jsonb,
            18,
            'Majalah pendidikan dasar, jurnal pendidikan dasar, buletin pendidikan dasar masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '372.5'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '372.5',
            'Kesenian untuk Pendidikan Dasar, Prakarya untuk Pendidikan Dasar, Kerajinan Tangan untuk Pendidikan Dasar',
            NULL,
            '372.5 Kesenian untuk Pendidikan Dasar, Prakarya untuk Pendidikan Dasar, Kerajinan Tangan untuk Pendidikan Dasar',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '372' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Pendidikan"}]'::jsonb,
            '[{"file":"Kelas 370-379.pdf","page":20,"raw_title":"372.5 Kesenian untuk Pendidikan Dasar, Prakarya untuk Pendidikan Dasar, Kerajinan Tangan untuk Pendidikan Dasar"}]'::jsonb,
            20,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '372.6'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '372.6',
            'Kemampuan Berbahasa untuk Pendidikan Dasar',
            NULL,
            '372.6 Kemampuan Berbahasa untuk Pendidikan Dasar',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '372' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Pendidikan"},{"type":"note","text":"Kemampuan berkomunikasi untuk pendidikan dasar, kemampuan berkomunikasi anak-anak masuk ke kelas ini."},{"type":"note","text":"Begitu juga tata bahasa untuk anak-anak, bahasa Inggris untuk anak-anak."}]'::jsonb,
            '[{"file":"Kelas 370-379.pdf","page":20,"raw_title":"372.6 Kemampuan Berbahasa untuk Pendidikan Dasar"}]'::jsonb,
            20,
            'Kemampuan berkomunikasi untuk pendidikan dasar, kemampuan berkomunikasi anak-anak masuk ke kelas ini.
Begitu juga tata bahasa untuk anak-anak, bahasa Inggris untuk anak-anak.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '372.07'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '372.07',
            'Pendidikan untuk Pendidikan Dasar, Pelatihan untuk Pendidikan Dasar',
            NULL,
            '372.07 Pendidikan untuk Pendidikan Dasar, Pelatihan untuk Pendidikan Dasar',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '372' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Pendidikan"},{"type":"note","text":"Pendidikan guru sekolah dasar/PGSD, pendidikan guru taman kanak-kanak/PGTK masuk ke kelas ini."},{"type":"note","text":"Organisasi dan Aktivitas pada Pendidikan Dasar"}]'::jsonb,
            '[{"file":"Kelas 370-379.pdf","page":18,"raw_title":"372.07 Pendidikan untuk Pendidikan Dasar, Pelatihan untuk Pendidikan Dasar"}]'::jsonb,
            18,
            'Pendidikan guru sekolah dasar/PGSD, pendidikan guru taman kanak-kanak/PGTK masuk ke kelas ini.
Organisasi dan Aktivitas pada Pendidikan Dasar'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '372.7'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '372.7',
            'Matematika untuk Pendidikan Dasar',
            NULL,
            '372.7 Matematika untuk Pendidikan Dasar',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '372' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Pendidikan"},{"type":"note","text":"Berhitung dan mengenal angka-angka masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 370-379.pdf","page":21,"raw_title":"372.7 Matematika untuk Pendidikan Dasar"}]'::jsonb,
            21,
            'Berhitung dan mengenal angka-angka masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '372.8'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '372.8',
            'Pengajaran Lainnya untuk Pendidikan Dasar',
            NULL,
            '372.8 Pengajaran Lainnya untuk Pendidikan Dasar',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '372' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Pendidikan"}]'::jsonb,
            '[{"file":"Kelas 370-379.pdf","page":21,"raw_title":"372.8 Pengajaran Lainnya untuk Pendidikan Dasar"}]'::jsonb,
            21,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '372.025'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '372.025',
            'Direktori Pendidikan Dasar',
            NULL,
            '372.025 Direktori Pendidikan Dasar',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '372' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Pendidikan"}]'::jsonb,
            '[{"file":"Kelas 370-379.pdf","page":18,"raw_title":"372.025 Direktori Pendidikan Dasar"}]'::jsonb,
            18,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '372.91 - 372.99'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '372.91 - 372.99',
            'Pendidikan Dasar di Lokasi Tertentu',
            NULL,
            '372.91 - 372.99 Pendidikan Dasar di Lokasi Tertentu',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '372' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'number_range',
            'verified',
            'pending',
            TRUE,
            FALSE,
            '[{"type":"group_header","text":"Pendidikan"},{"type":"note","text":"Tambahkan pada nomor dasar 372.9 notasi 1 - 9 dari Tabel 2 ."},{"type":"example","text":"Contoh: pendidikan dasar di Brazil 372.981."}]'::jsonb,
            '[{"file":"Kelas 370-379.pdf","page":22,"raw_title":"372.91 - 372.99 Pendidikan Dasar di Lokasi Tertentu"}]'::jsonb,
            22,
            'Tambahkan pada nomor dasar 372.9 notasi 1 - 9 dari Tabel 2 .
Contoh: pendidikan dasar di Brazil 372.981.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '372.901 - 372.905'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '372.901 - 372.905',
            'Periode Sejarah Pendidikan Dasar',
            NULL,
            '372.901 - 372.905 Periode Sejarah Pendidikan Dasar',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '372' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'number_range',
            'verified',
            'pending',
            TRUE,
            FALSE,
            '[{"type":"group_header","text":"Pendidikan"},{"type":"note","text":"Tambahkan pada nomor dasar 372.9 notasi 01 - 05 dari Tabel 1 ."},{"type":"example","text":"Contoh: pendidikan dasar pada abad 21 372.905."}]'::jsonb,
            '[{"file":"Kelas 370-379.pdf","page":22,"raw_title":"372.901 - 372.905 Periode Sejarah Pendidikan Dasar"}]'::jsonb,
            22,
            'Tambahkan pada nomor dasar 372.9 notasi 01 - 05 dari Tabel 1 .
Contoh: pendidikan dasar pada abad 21 372.905.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '372.9598'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '372.9598',
            'Pendidikan Dasar di Indonesia',
            NULL,
            '372.9598 Pendidikan Dasar di Indonesia',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '372' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Pendidikan"},{"type":"note","text":"Sejarah pendidikan dasar di Indonesia masuk ke kelas ini."},{"type":"note","text":"Tambahkan pada nomor dasar 372.9 notasi dari Tabel 2 Perluasan Wilayah Indonesia untuk lokasi yang lebih rinci."},{"type":"example","text":"Contoh: pendidikan dasar di DKI Jakarta 372.959822."},{"type":"note","text":"Pendidikan Lanjutan, Pendidikan Menengah"}]'::jsonb,
            '[{"file":"Kelas 370-379.pdf","page":22,"raw_title":"372.9598 Pendidikan Dasar di Indonesia"}]'::jsonb,
            22,
            'Sejarah pendidikan dasar di Indonesia masuk ke kelas ini.
Tambahkan pada nomor dasar 372.9 notasi dari Tabel 2 Perluasan Wilayah Indonesia untuk lokasi yang lebih rinci.
Contoh: pendidikan dasar di DKI Jakarta 372.959822.
Pendidikan Lanjutan, Pendidikan Menengah'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '373.01'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '373.01',
            'Filsafat dan Teori Pendidikan Lanjutan',
            NULL,
            '373.01 Filsafat dan Teori Pendidikan Lanjutan',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '373' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Pendidikan"},{"type":"note","text":"Filsafat dan teori pendidikan menengah masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 370-379.pdf","page":23,"raw_title":"373.01 Filsafat dan Teori Pendidikan Lanjutan"}]'::jsonb,
            23,
            'Filsafat dan teori pendidikan menengah masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '373.1'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '373.1',
            'Organisasi dan Aktivitas Pendidikan Lanjutan',
            NULL,
            '373.1 Organisasi dan Aktivitas Pendidikan Lanjutan',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '373' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Pendidikan"},{"type":"note","text":"Organisasi dan aktivitas pendidikan menengah masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 370-379.pdf","page":23,"raw_title":"373.1 Organisasi dan Aktivitas Pendidikan Lanjutan"}]'::jsonb,
            23,
            'Organisasi dan aktivitas pendidikan menengah masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '373.01 - 373.08'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '373.01 - 373.08',
            'Subdivisi Standar dari Pendidikan Lanjutan',
            NULL,
            '373.01 - 373.08 Subdivisi Standar dari Pendidikan Lanjutan',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '373' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'number_range',
            'verified',
            'pending',
            TRUE,
            FALSE,
            '[{"type":"group_header","text":"Pendidikan"}]'::jsonb,
            '[{"file":"Kelas 370-379.pdf","page":23,"raw_title":"373.01 - 373.08 Subdivisi Standar dari Pendidikan Lanjutan"}]'::jsonb,
            23,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '373.3 - 373.9'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '373.3 - 373.9',
            'Pendidikan Lanjutan di Lokasi Tertentu',
            NULL,
            '373.3 - 373.9 Pendidikan Lanjutan di Lokasi Tertentu',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '373' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'number_range',
            'verified',
            'pending',
            TRUE,
            FALSE,
            '[{"type":"group_header","text":"Pendidikan"},{"type":"note","text":"Tambahkan pada nomor dasar 373 notasi 3 - 9 dari Tabel 2 ."},{"type":"example","text":"Contoh: pendidikan lanjutan di Australia, pendidikan menengah di Australia 373.94."}]'::jsonb,
            '[{"file":"Kelas 370-379.pdf","page":24,"raw_title":"373.3 - 373.9 Pendidikan Lanjutan di Lokasi Tertentu"}]'::jsonb,
            24,
            'Tambahkan pada nomor dasar 373 notasi 3 - 9 dari Tabel 2 .
Contoh: pendidikan lanjutan di Australia, pendidikan menengah di Australia 373.94.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '373.05'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '373.05',
            'Terbitan Berseri Pendidikan Lanjutan, Terbitan Berkala Pendidikan Lanjutan',
            NULL,
            '373.05 Terbitan Berseri Pendidikan Lanjutan, Terbitan Berkala Pendidikan Lanjutan',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '373' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Pendidikan"},{"type":"note","text":"Majalah pendidikan lanjutan, jurnal pendidikan lanjutan, buletin pendidikan lanjutan masuk ke kelas ini."},{"type":"note","text":"Begitu juga majalah pendidikan menengah, jurnal pendidikan menengah, buletin pendidikan menengah."},{"type":"note","text":"Organisasi dan Aktivitas Pendidikan Lanjutan"}]'::jsonb,
            '[{"file":"Kelas 370-379.pdf","page":23,"raw_title":"373.05 Terbitan Berseri Pendidikan Lanjutan, Terbitan Berkala Pendidikan Lanjutan"}]'::jsonb,
            23,
            'Majalah pendidikan lanjutan, jurnal pendidikan lanjutan, buletin pendidikan lanjutan masuk ke kelas ini.
Begitu juga majalah pendidikan menengah, jurnal pendidikan menengah, buletin pendidikan menengah.
Organisasi dan Aktivitas Pendidikan Lanjutan'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '373.23'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '373.23',
            'Tingkatan Tertentu dalam Pendidikan Lanjutan',
            NULL,
            '373.23 Tingkatan Tertentu dalam Pendidikan Lanjutan',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '373' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Pendidikan"}]'::jsonb,
            '[{"file":"Kelas 370-379.pdf","page":23,"raw_title":"373.23 Tingkatan Tertentu dalam Pendidikan Lanjutan"}]'::jsonb,
            23,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '373.24'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '373.24',
            'Akademi, Pendidikan Kejuruan dan Sekolah Kejuruan',
            NULL,
            '373.24 Akademi, Pendidikan Kejuruan dan Sekolah Kejuruan',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '373' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Pendidikan"},{"type":"note","text":"Sekolah menengah kejuruan/SMK, sekolah teknik menengah/STM masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 370-379.pdf","page":23,"raw_title":"373.24 Akademi, Pendidikan Kejuruan dan Sekolah Kejuruan"}]'::jsonb,
            23,
            'Sekolah menengah kejuruan/SMK, sekolah teknik menengah/STM masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '373.025'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '373.025',
            'Direktori Pendidikan Lanjutan',
            NULL,
            '373.025 Direktori Pendidikan Lanjutan',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '373' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Pendidikan"}]'::jsonb,
            '[{"file":"Kelas 370-379.pdf","page":23,"raw_title":"373.025 Direktori Pendidikan Lanjutan"}]'::jsonb,
            23,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '373.598'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '373.598',
            'Pendidikan Lanjutan di Indonesia',
            NULL,
            '373.598 Pendidikan Lanjutan di Indonesia',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '373' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Pendidikan"},{"type":"note","text":"Pendidikan menengah di Indonesia masuk ke kelas ini."},{"type":"note","text":"Begitu juga sejarah pendidikan menengah di Indonesia, sejarah pendidikan lanjutan di Indonesia."},{"type":"note","text":"Tambahkan pada nomor dasar 373 notasi dari Tabel 2 Perluasan Wilayah Indonesia untuk lokasi yang lebih rinci."},{"type":"example","text":"Contoh: pendidikan lanjutan di Kota Madiun 373.5982832, pendidikan menengah di Kabupaten Ponorogo 373.5982811."},{"type":"note","text":"Pendidikan untuk Orang Dewasa"}]'::jsonb,
            '[{"file":"Kelas 370-379.pdf","page":24,"raw_title":"373.598 Pendidikan Lanjutan di Indonesia"}]'::jsonb,
            24,
            'Pendidikan menengah di Indonesia masuk ke kelas ini.
Begitu juga sejarah pendidikan menengah di Indonesia, sejarah pendidikan lanjutan di Indonesia.
Tambahkan pada nomor dasar 373 notasi dari Tabel 2 Perluasan Wilayah Indonesia untuk lokasi yang lebih rinci.
Contoh: pendidikan lanjutan di Kota Madiun 373.5982832, pendidikan menengah di Kabupaten Ponorogo 373.5982811.
Pendidikan untuk Orang Dewasa'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '374.001'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '374.001',
            'Filsafat dan Teori Pendidikan untuk Orang Dewasa',
            NULL,
            '374.001 Filsafat dan Teori Pendidikan untuk Orang Dewasa',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '374' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Pendidikan"}]'::jsonb,
            '[{"file":"Kelas 370-379.pdf","page":24,"raw_title":"374.001 Filsafat dan Teori Pendidikan untuk Orang Dewasa"}]'::jsonb,
            24,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '374.001 - 374.008'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '374.001 - 374.008',
            'Subdivisi Standar dari Pendidikan untuk Orang Dewasa',
            NULL,
            '374.001 - 374.008 Subdivisi Standar dari Pendidikan untuk Orang Dewasa',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '374' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'number_range',
            'verified',
            'pending',
            TRUE,
            FALSE,
            '[{"type":"group_header","text":"Pendidikan"}]'::jsonb,
            '[{"file":"Kelas 370-379.pdf","page":24,"raw_title":"374.001 - 374.008 Subdivisi Standar dari Pendidikan untuk Orang Dewasa"}]'::jsonb,
            24,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '374.4'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '374.4',
            'Pendidikan Jarak Jauh untuk Orang Dewasa',
            NULL,
            '374.4 Pendidikan Jarak Jauh untuk Orang Dewasa',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '374' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Pendidikan"},{"type":"note","text":"Metode Pendidikan Terbuka dan Pendidikan Jarak Jauh untuk orang dewasa masuk ke kelas ini."},{"type":"note","text":"Begitu juga kelas korespondensi, kursus, les, sekolah malam untuk orang dewasa."}]'::jsonb,
            '[{"file":"Kelas 370-379.pdf","page":25,"raw_title":"374.4 Pendidikan Jarak Jauh untuk Orang Dewasa"}]'::jsonb,
            25,
            'Metode Pendidikan Terbuka dan Pendidikan Jarak Jauh untuk orang dewasa masuk ke kelas ini.
Begitu juga kelas korespondensi, kursus, les, sekolah malam untuk orang dewasa.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '374.005'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '374.005',
            'Terbitan Berseri Pendidikan untuk Orang Dewasa, Terbitan Berkala Pendidikan untuk Orang Dewasa',
            NULL,
            '374.005 Terbitan Berseri Pendidikan untuk Orang Dewasa, Terbitan Berkala Pendidikan untuk Orang Dewasa',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '374' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Pendidikan"},{"type":"note","text":"Majalah pendidikan untuk orang dewasa, jurnal pendidikan untuk orang dewasa, buletin pendidikan untuk orang dewasa masuk ke"},{"type":"note","text":"kelas ini."},{"type":"note","text":"Organisasi dan Aktivitas Pendidikan untuk Orang Dewasa"}]'::jsonb,
            '[{"file":"Kelas 370-379.pdf","page":24,"raw_title":"374.005 Terbitan Berseri Pendidikan untuk Orang Dewasa, Terbitan Berkala Pendidikan untuk Orang Dewasa"}]'::jsonb,
            24,
            'Majalah pendidikan untuk orang dewasa, jurnal pendidikan untuk orang dewasa, buletin pendidikan untuk orang dewasa masuk ke
kelas ini.
Organisasi dan Aktivitas Pendidikan untuk Orang Dewasa'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '374.9'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '374.9',
            'Pendidikan untuk Orang Dewasa di Lokasi Tertentu',
            NULL,
            '374.9 Pendidikan untuk Orang Dewasa di Lokasi Tertentu',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '374' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Pendidikan"},{"type":"note","text":"Tambahkan pada nomor dasar 374.9 notasi 01 - 9 dari Tabel 2 ."},{"type":"example","text":"Contoh: pendidikan untuk orang dewasa di Kanada 374.971."}]'::jsonb,
            '[{"file":"Kelas 370-379.pdf","page":25,"raw_title":"374.9 Pendidikan untuk Orang Dewasa di Lokasi Tertentu"}]'::jsonb,
            25,
            'Tambahkan pada nomor dasar 374.9 notasi 01 - 9 dari Tabel 2 .
Contoh: pendidikan untuk orang dewasa di Kanada 374.971.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '374.012'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '374.012',
            'Pendidikan Dasar untuk Orang Dewasa',
            NULL,
            '374.012 Pendidikan Dasar untuk Orang Dewasa',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '374' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Pendidikan"},{"type":"note","text":"Pendidikan remidi untuk orang dewasa masuk ke kelas ini."},{"type":"note","text":"Begitu juga kejar paket."}]'::jsonb,
            '[{"file":"Kelas 370-379.pdf","page":24,"raw_title":"374.012 Pendidikan Dasar untuk Orang Dewasa"}]'::jsonb,
            24,
            'Pendidikan remidi untuk orang dewasa masuk ke kelas ini.
Begitu juga kejar paket.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '374.0025'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '374.0025',
            'Direktori Pendidikan untuk Orang Dewasa',
            NULL,
            '374.0025 Direktori Pendidikan untuk Orang Dewasa',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '374' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Pendidikan"}]'::jsonb,
            '[{"file":"Kelas 370-379.pdf","page":24,"raw_title":"374.0025 Direktori Pendidikan untuk Orang Dewasa"}]'::jsonb,
            24,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '370.152'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '370.152',
            'Pendidikan Kesadaran, Pendidikan Kognisi',
            NULL,
            '370.152 Pendidikan Kesadaran, Pendidikan Kognisi',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '370.15' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Pendidikan"}]'::jsonb,
            '[{"file":"Kelas 370-379.pdf","page":2,"raw_title":"370.152 Pendidikan Kesadaran, Pendidikan Kognisi"}]'::jsonb,
            2,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '370.154'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '370.154',
            'Motivasi Belajar, Dorongan Belajar, Motivasi Pembelajaran',
            NULL,
            '370.154 Motivasi Belajar, Dorongan Belajar, Motivasi Pembelajaran',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '370.15' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Pendidikan"}]'::jsonb,
            '[{"file":"Kelas 370-379.pdf","page":3,"raw_title":"370.154 Motivasi Belajar, Dorongan Belajar, Motivasi Pembelajaran"}]'::jsonb,
            3,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '371.12'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '371.12',
            'Kualifikasi Guru, Profesionalisme Guru, Profesionalitas Guru',
            NULL,
            '371.12 Kualifikasi Guru, Profesionalisme Guru, Profesionalitas Guru',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '371.1' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Pendidikan"},{"type":"note","text":"Kualifikasi tenaga pendidik, guru profesional masuk ke kelas ini."},{"type":"note","text":"Begitu juga sertifikasi guru, kompetensi guru."}]'::jsonb,
            '[{"file":"Kelas 370-379.pdf","page":6,"raw_title":"371.12 Kualifikasi Guru, Profesionalisme Guru, Profesionalitas Guru"}]'::jsonb,
            6,
            'Kualifikasi tenaga pendidik, guru profesional masuk ke kelas ini.
Begitu juga sertifikasi guru, kompetensi guru.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '371.14'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '371.14',
            'Organisasi Guru',
            NULL,
            '371.14 Organisasi Guru',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '371.1' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Pendidikan"}]'::jsonb,
            '[{"file":"Kelas 370-379.pdf","page":7,"raw_title":"371.14 Organisasi Guru"}]'::jsonb,
            7,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '371.19'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '371.19',
            'Hubungan Sekolah dengan Masyarakat Sekitar',
            NULL,
            '371.19 Hubungan Sekolah dengan Masyarakat Sekitar',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '371.1' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Pendidikan"}]'::jsonb,
            '[{"file":"Kelas 370-379.pdf","page":7,"raw_title":"371.19 Hubungan Sekolah dengan Masyarakat Sekitar"}]'::jsonb,
            7,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '371.21'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '371.21',
            'Penerimaan Murid, Penerimaan Siswa',
            NULL,
            '371.21 Penerimaan Murid, Penerimaan Siswa',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '371.2' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Pendidikan"},{"type":"note","text":"Prosedur penerimaan murid baru, prosedur penerimaan siswa baru masuk ke kelas ini."},{"type":"exclusion_note","text":"Jangan digunakan untuk karya komprehensif tentang murid; kelaskan di 371.8."}]'::jsonb,
            '[{"file":"Kelas 370-379.pdf","page":8,"raw_title":"371.21 Penerimaan Murid, Penerimaan Siswa"}]'::jsonb,
            8,
            'Prosedur penerimaan murid baru, prosedur penerimaan siswa baru masuk ke kelas ini.
Jangan digunakan untuk karya komprehensif tentang murid; kelaskan di 371.8.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '371.22'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '371.22',
            'Bantuan Sekolah',
            NULL,
            '371.22 Bantuan Sekolah',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '371.2' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Pendidikan"},{"type":"note","text":"Dana biaya operasional sekolah/dana BOS masuk ke kelas ini."},{"type":"note","text":"Begitu juga biaya sekolah, iuran sekolah."}]'::jsonb,
            '[{"file":"Kelas 370-379.pdf","page":8,"raw_title":"371.22 Bantuan Sekolah"}]'::jsonb,
            8,
            'Dana biaya operasional sekolah/dana BOS masuk ke kelas ini.
Begitu juga biaya sekolah, iuran sekolah.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '371.23'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '371.23',
            'Tahun Pelajaran, Tahun Ajaran',
            NULL,
            '371.23 Tahun Pelajaran, Tahun Ajaran',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '371.2' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Pendidikan"},{"type":"note","text":"Kalender sekolah masuk ke kelas ini."},{"type":"note","text":"Begitu juga sekolah musim panas."}]'::jsonb,
            '[{"file":"Kelas 370-379.pdf","page":9,"raw_title":"371.23 Tahun Pelajaran, Tahun Ajaran"}]'::jsonb,
            9,
            'Kalender sekolah masuk ke kelas ini.
Begitu juga sekolah musim panas.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '371.24'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '371.24',
            'Jadwal Sekolah, Hari Efektif Sekolah',
            NULL,
            '371.24 Jadwal Sekolah, Hari Efektif Sekolah',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '371.2' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Pendidikan"}]'::jsonb,
            '[{"file":"Kelas 370-379.pdf","page":9,"raw_title":"371.24 Jadwal Sekolah, Hari Efektif Sekolah"}]'::jsonb,
            9,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '371.25'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '371.25',
            'Pengelompokan Murid, Pengelompokan Siswa',
            NULL,
            '371.25 Pengelompokan Murid, Pengelompokan Siswa',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '371.2' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Pendidikan"},{"type":"exclusion_note","text":"Jangan digunakan untuk karya komprehensif tentang murid; kelaskan di 371.8."}]'::jsonb,
            '[{"file":"Kelas 370-379.pdf","page":9,"raw_title":"371.25 Pengelompokan Murid, Pengelompokan Siswa"}]'::jsonb,
            9,
            'Jangan digunakan untuk karya komprehensif tentang murid; kelaskan di 371.8.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '371.26'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '371.26',
            'Ujian Akademik, Tes Akademik',
            NULL,
            '371.26 Ujian Akademik, Tes Akademik',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '371.2' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Pendidikan"},{"type":"note","text":"Ujian nasional/unas masuk ke kelas ini."},{"type":"note","text":"Begitu juga tes hasil belajar, tes prestasi belajar."}]'::jsonb,
            '[{"file":"Kelas 370-379.pdf","page":9,"raw_title":"371.26 Ujian Akademik, Tes Akademik"}]'::jsonb,
            9,
            'Ujian nasional/unas masuk ke kelas ini.
Begitu juga tes hasil belajar, tes prestasi belajar.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '371.27'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '371.27',
            'Ujian Sekolah, Ujian Kelas',
            NULL,
            '371.27 Ujian Sekolah, Ujian Kelas',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '371.2' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Pendidikan"},{"type":"note","text":"Ulangan harian masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 370-379.pdf","page":9,"raw_title":"371.27 Ujian Sekolah, Ujian Kelas"}]'::jsonb,
            9,
            'Ulangan harian masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '371.28'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '371.28',
            'Kenaikan Kelas, Tinggal Kelas',
            NULL,
            '371.28 Kenaikan Kelas, Tinggal Kelas',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '371.2' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Pendidikan"},{"type":"note","text":"Tidak naik kelas, mengulang kelas masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 370-379.pdf","page":10,"raw_title":"371.28 Kenaikan Kelas, Tinggal Kelas"}]'::jsonb,
            10,
            'Tidak naik kelas, mengulang kelas masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '371.29'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '371.29',
            'Perpindahan Murid, Perpindahan Siswa',
            NULL,
            '371.29 Perpindahan Murid, Perpindahan Siswa',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '371.2' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Pendidikan"},{"type":"note","text":"Pindah sekolah masuk ke kelas ini."},{"type":"exclusion_note","text":"Jangan digunakan untuk karya komprehensif tentang murid; kelaskan di 371.8."}]'::jsonb,
            '[{"file":"Kelas 370-379.pdf","page":10,"raw_title":"371.29 Perpindahan Murid, Perpindahan Siswa"}]'::jsonb,
            10,
            'Pindah sekolah masuk ke kelas ini.
Jangan digunakan untuk karya komprehensif tentang murid; kelaskan di 371.8.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '371.32'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '371.32',
            'Penggunaan Buku Teks, Penggunaan Buku Pelajaran',
            NULL,
            '371.32 Penggunaan Buku Teks, Penggunaan Buku Pelajaran',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '371.3' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Pendidikan"},{"type":"note","text":"Kumpulan soal-soal umum masuk ke kelas ini."},{"type":"note","text":"Berdasarkan instruksi Jadwal DDC Edisi 23 Volume 2 halaman 819: masukkan buku teks, buku pelajaran, lembar kerja siswa/LKS,"},{"type":"note","text":"modul, diktat, kumpulan soal-soal, silabus khusus dari spesifik disiplin subjek ilmu pengetahuan ke dalam subjek utama masing-masing"},{"type":"note","text":"mulai nomor 001 - 999."},{"type":"example","text":"Contoh: 004 untuk teks pelajaran komputer, 194 untuk pelajaran filsafat Prancis, 155.4 untuk pendidikan psikologi anak, 301 untuk"},{"type":"note","text":"pelajaran sosiologi, 331 untuk pelajaran ekonomi perburuhan, 510 untuk buku teks pelajaran matematika, 513 untuk modul pelajaran"},{"type":"note","text":"aritmetika, 618 untuk diktat kebidanan, 621.381 untuk modul elektronika, dan lain-lain."}]'::jsonb,
            '[{"file":"Kelas 370-379.pdf","page":10,"raw_title":"371.32 Penggunaan Buku Teks, Penggunaan Buku Pelajaran"}]'::jsonb,
            10,
            'Kumpulan soal-soal umum masuk ke kelas ini.
Berdasarkan instruksi Jadwal DDC Edisi 23 Volume 2 halaman 819: masukkan buku teks, buku pelajaran, lembar kerja siswa/LKS,
modul, diktat, kumpulan soal-soal, silabus khusus dari spesifik disiplin subjek ilmu pengetahuan ke dalam subjek utama masing-masing
mulai nomor 001 - 999.
Contoh: 004 untuk teks pelajaran komputer, 194 untuk pelajaran filsafat Prancis, 155.4 untuk pendidikan psikologi anak, 301 untuk
pelajaran sosiologi, 331 untuk pelajaran ekonomi perburuhan, 510 untuk buku teks pelajaran matematika, 513 untuk modul pelajaran
aritmetika, 618 untuk diktat kebidanan, 621.381 untuk modul elektronika, dan lain-lain.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '371.33'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '371.33',
            'Alat Bantu Mengajar, Peralatan Pembelajaran, Perlengkapan Pengajaran',
            NULL,
            '371.33 Alat Bantu Mengajar, Peralatan Pembelajaran, Perlengkapan Pengajaran',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '371.3' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Pendidikan"},{"type":"note","text":"Media pendidikan, teknologi pendidikan, materi pengajaran masuk ke kelas ini."},{"type":"note","text":"Begitu juga silabus pelajaran, silabus pembelajaran."},{"type":"note","text":"Begitu juga alat peraga pendidikan."}]'::jsonb,
            '[{"file":"Kelas 370-379.pdf","page":11,"raw_title":"371.33 Alat Bantu Mengajar, Peralatan Pembelajaran, Perlengkapan Pengajaran"}]'::jsonb,
            11,
            'Media pendidikan, teknologi pendidikan, materi pengajaran masuk ke kelas ini.
Begitu juga silabus pelajaran, silabus pembelajaran.
Begitu juga alat peraga pendidikan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '371.35'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '371.35',
            'Metode Pendidikan Jarak Jauh',
            NULL,
            '371.35 Metode Pendidikan Jarak Jauh',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '371.3' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Pendidikan"},{"type":"note","text":"Metode Pendidikan Terbuka dan Pendidikan Jarak Jauh masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 370-379.pdf","page":11,"raw_title":"371.35 Metode Pendidikan Jarak Jauh"}]'::jsonb,
            11,
            'Metode Pendidikan Terbuka dan Pendidikan Jarak Jauh masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '371.36'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '371.36',
            'Metode Pembelajaran Tertentu, Metode Pengajaran Tertentu',
            NULL,
            '371.36 Metode Pembelajaran Tertentu, Metode Pengajaran Tertentu',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '371.3' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Pendidikan"},{"type":"note","text":"Pembelajaran kooperatif, pembelajaran berkelompok, belajar bersama, belajar kelompok masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 370-379.pdf","page":12,"raw_title":"371.36 Metode Pembelajaran Tertentu, Metode Pengajaran Tertentu"}]'::jsonb,
            12,
            'Pembelajaran kooperatif, pembelajaran berkelompok, belajar bersama, belajar kelompok masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '371.37'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '371.37',
            'Pembelajaran dengan Metode Hafalan dan Diskusi',
            NULL,
            '371.37 Pembelajaran dengan Metode Hafalan dan Diskusi',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '371.3' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Pendidikan"},{"type":"note","text":"Pengajaran dengan metode menghafal, pengajaran dengan metode seminar masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 370-379.pdf","page":12,"raw_title":"371.37 Pembelajaran dengan Metode Hafalan dan Diskusi"}]'::jsonb,
            12,
            'Pengajaran dengan metode menghafal, pengajaran dengan metode seminar masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '371.38'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '371.38',
            'Pembelajaran dengan Metode di Luar Kelas',
            NULL,
            '371.38 Pembelajaran dengan Metode di Luar Kelas',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '371.3' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Pendidikan"},{"type":"note","text":"Pengajaran dengan metode outbound masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 370-379.pdf","page":12,"raw_title":"371.38 Pembelajaran dengan Metode di Luar Kelas"}]'::jsonb,
            12,
            'Pengajaran dengan metode outbound masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '371.39'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '371.39',
            'Metode Pembelajaran Lainnya, Metode Pengajaran Lainnya',
            NULL,
            '371.39 Metode Pembelajaran Lainnya, Metode Pengajaran Lainnya',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '371.3' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Pendidikan"}]'::jsonb,
            '[{"file":"Kelas 370-379.pdf","page":12,"raw_title":"371.39 Metode Pembelajaran Lainnya, Metode Pengajaran Lainnya"}]'::jsonb,
            12,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '371.042'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '371.042',
            'Sekolah di Rumah',
            NULL,
            '371.042 Sekolah di Rumah',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '371.04' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Pendidikan"}]'::jsonb,
            '[{"file":"Kelas 370-379.pdf","page":5,"raw_title":"371.042 Sekolah di Rumah"}]'::jsonb,
            5,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '371.42'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '371.42',
            'Bimbingan Pendidikan, Kunjungan Pendidikan',
            NULL,
            '371.42 Bimbingan Pendidikan, Kunjungan Pendidikan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '371.4' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Pendidikan"},{"type":"note","text":"Bimbingan belajar selama liburan masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 370-379.pdf","page":13,"raw_title":"371.42 Bimbingan Pendidikan, Kunjungan Pendidikan"}]'::jsonb,
            13,
            'Bimbingan belajar selama liburan masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '371.46'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '371.46',
            'Konseling Pribadi Murid, Konseling Pribadi Siswa',
            NULL,
            '371.46 Konseling Pribadi Murid, Konseling Pribadi Siswa',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '371.4' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Pendidikan"},{"type":"note","text":"Bimbingan konseling terhadap murid/siswa yang bermasalah dengan emosi, kepribadian dan masalah sosial masuk ke kelas ini."},{"type":"note","text":"Begitu juga bimbingan belajar/bimbel."},{"type":"exclusion_note","text":"Jangan digunakan untuk karya komprehensif tentang murid; kelaskan di 371.8."}]'::jsonb,
            '[{"file":"Kelas 370-379.pdf","page":13,"raw_title":"371.46 Konseling Pribadi Murid, Konseling Pribadi Siswa"}]'::jsonb,
            13,
            'Bimbingan konseling terhadap murid/siswa yang bermasalah dengan emosi, kepribadian dan masalah sosial masuk ke kelas ini.
Begitu juga bimbingan belajar/bimbel.
Jangan digunakan untuk karya komprehensif tentang murid; kelaskan di 371.8.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '371.51'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '371.51',
            'Peraturan Umum tentang Disiplin Sekolah',
            NULL,
            '371.51 Peraturan Umum tentang Disiplin Sekolah',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '371.5' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Pendidikan"},{"type":"note","text":"Sistem kehormatan sekolah masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 370-379.pdf","page":13,"raw_title":"371.51 Peraturan Umum tentang Disiplin Sekolah"}]'::jsonb,
            13,
            'Sistem kehormatan sekolah masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '371.53'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '371.53',
            'Penghargaan untuk Murid, Penghargaan untuk Siswa',
            NULL,
            '371.53 Penghargaan untuk Murid, Penghargaan untuk Siswa',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '371.5' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Pendidikan"},{"type":"exclusion_note","text":"Jangan digunakan untuk karya komprehensif tentang murid; kelaskan di 371.8."}]'::jsonb,
            '[{"file":"Kelas 370-379.pdf","page":13,"raw_title":"371.53 Penghargaan untuk Murid, Penghargaan untuk Siswa"}]'::jsonb,
            13,
            'Jangan digunakan untuk karya komprehensif tentang murid; kelaskan di 371.8.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '371.54'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '371.54',
            'Hukuman untuk Murid, Hukuman untuk Siswa',
            NULL,
            '371.54 Hukuman untuk Murid, Hukuman untuk Siswa',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '371.5' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Pendidikan"},{"type":"note","text":"Hukuman dikeluarkan dari sekolah, hukuman tidak boleh mengikuti pelajaran masuk ke kelas ini."},{"type":"note","text":"Begitu juga hukuman sementara, skorsing."},{"type":"exclusion_note","text":"Jangan digunakan untuk karya komprehensif tentang murid; kelaskan di 371.8."}]'::jsonb,
            '[{"file":"Kelas 370-379.pdf","page":14,"raw_title":"371.54 Hukuman untuk Murid, Hukuman untuk Siswa"}]'::jsonb,
            14,
            'Hukuman dikeluarkan dari sekolah, hukuman tidak boleh mengikuti pelajaran masuk ke kelas ini.
Begitu juga hukuman sementara, skorsing.
Jangan digunakan untuk karya komprehensif tentang murid; kelaskan di 371.8.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '371.58'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '371.58',
            'Permasalahan Disiplin Sekolah',
            NULL,
            '371.58 Permasalahan Disiplin Sekolah',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '371.5' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Pendidikan"},{"type":"note","text":"Pelanggaran disiplin sekolah masuk ke kelas ini."},{"type":"note","text":"Begitu juga bullying, gangguan, perundungan, penindasan di sekolah."}]'::jsonb,
            '[{"file":"Kelas 370-379.pdf","page":14,"raw_title":"371.58 Permasalahan Disiplin Sekolah"}]'::jsonb,
            14,
            'Pelanggaran disiplin sekolah masuk ke kelas ini.
Begitu juga bullying, gangguan, perundungan, penindasan di sekolah.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '371.59'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '371.59',
            'Partisipasi Murid, Partisipasi Siswa',
            NULL,
            '371.59 Partisipasi Murid, Partisipasi Siswa',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '371.5' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Pendidikan"},{"type":"note","text":"Partisipasi dalam administrasi sekolah masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 370-379.pdf","page":14,"raw_title":"371.59 Partisipasi Murid, Partisipasi Siswa"}]'::jsonb,
            14,
            'Partisipasi dalam administrasi sekolah masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '371.61'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '371.61',
            'Lokasi Sekolah',
            NULL,
            '371.61 Lokasi Sekolah',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '371.6' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Pendidikan"}]'::jsonb,
            '[{"file":"Kelas 370-379.pdf","page":14,"raw_title":"371.61 Lokasi Sekolah"}]'::jsonb,
            14,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '371.62'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '371.62',
            'Bangunan dan Ruang Sekolah',
            NULL,
            '371.62 Bangunan dan Ruang Sekolah',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '371.6' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Pendidikan"}]'::jsonb,
            '[{"file":"Kelas 370-379.pdf","page":14,"raw_title":"371.62 Bangunan dan Ruang Sekolah"}]'::jsonb,
            14,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '371.63'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '371.63',
            'Perabot Sekolah',
            NULL,
            '371.63 Perabot Sekolah',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '371.6' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Pendidikan"},{"type":"note","text":"Furnitur sekolah, peralatan sekolah masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 370-379.pdf","page":14,"raw_title":"371.63 Perabot Sekolah"}]'::jsonb,
            14,
            'Furnitur sekolah, peralatan sekolah masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '371.68'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '371.68',
            'Pemeliharaan dan Perbaikan Fasilitas Sekolah',
            NULL,
            '371.68 Pemeliharaan dan Perbaikan Fasilitas Sekolah',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '371.6' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Pendidikan"},{"type":"note","text":"Renovasi sekolah masuk ke kelas ini."},{"type":"note","text":"Begitu juga prosedur pemeliharaan dan perbaikan bangunan sekolah."}]'::jsonb,
            '[{"file":"Kelas 370-379.pdf","page":15,"raw_title":"371.68 Pemeliharaan dan Perbaikan Fasilitas Sekolah"}]'::jsonb,
            15,
            'Renovasi sekolah masuk ke kelas ini.
Begitu juga prosedur pemeliharaan dan perbaikan bangunan sekolah.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '371.71'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '371.71',
            'Layanan Kesehatan Sekolah dan Topik yang Berkaitan',
            NULL,
            '371.71 Layanan Kesehatan Sekolah dan Topik yang Berkaitan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '371.7' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Pendidikan"},{"type":"note","text":"Layanan kesehatan untuk murid, layanan kesehatan untuk siswa, unit kesehatan sekolah/usaha kesehatan sekolah/UKS masuk ke"},{"type":"note","text":"kelas ini."},{"type":"note","text":"Begitu juga layanan gizi sekolah, layanan cafetaria sekolah, layanan kantin sekolah, layanan makan di sekolah."}]'::jsonb,
            '[{"file":"Kelas 370-379.pdf","page":15,"raw_title":"371.71 Layanan Kesehatan Sekolah dan Topik yang Berkaitan"}]'::jsonb,
            15,
            'Layanan kesehatan untuk murid, layanan kesehatan untuk siswa, unit kesehatan sekolah/usaha kesehatan sekolah/UKS masuk ke
kelas ini.
Begitu juga layanan gizi sekolah, layanan cafetaria sekolah, layanan kantin sekolah, layanan makan di sekolah.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '371.073'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '371.073',
            'Sekolah Buddha',
            NULL,
            '371.073 Sekolah Buddha',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '371.07' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Pendidikan"}]'::jsonb,
            '[{"file":"Kelas 370-379.pdf","page":5,"raw_title":"371.073 Sekolah Buddha"}]'::jsonb,
            5,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '371.074'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '371.074',
            'Sekolah Hindu',
            NULL,
            '371.074 Sekolah Hindu',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '371.07' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Pendidikan"}]'::jsonb,
            '[{"file":"Kelas 370-379.pdf","page":5,"raw_title":"371.074 Sekolah Hindu"}]'::jsonb,
            5,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '371.076'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '371.076',
            'Sekolah Yahudi',
            NULL,
            '371.076 Sekolah Yahudi',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '371.07' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Pendidikan"}]'::jsonb,
            '[{"file":"Kelas 370-379.pdf","page":6,"raw_title":"371.076 Sekolah Yahudi"}]'::jsonb,
            6,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '371.077'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '371.077',
            'Sekolah Islam',
            NULL,
            '371.077 Sekolah Islam',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '371.07' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Pendidikan"},{"type":"note","text":"Guru dan Aktivitas Pembelajaran"}]'::jsonb,
            '[{"file":"Kelas 370-379.pdf","page":6,"raw_title":"371.077 Sekolah Islam"}]'::jsonb,
            6,
            'Guru dan Aktivitas Pembelajaran'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '371.78'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '371.78',
            'Program Sekolah yang Berkaitan dengan Kejahatan',
            NULL,
            '371.78 Program Sekolah yang Berkaitan dengan Kejahatan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '371.7' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Pendidikan"},{"type":"note","text":"Karya komprehensif tentang kekerasan di sekolah masuk ke kelas ini."},{"type":"note","text":"Begitu juga kenakalan murid di sekolah, kenakalan siswa di sekolah, pelecehan seksual di sekolah."}]'::jsonb,
            '[{"file":"Kelas 370-379.pdf","page":15,"raw_title":"371.78 Program Sekolah yang Berkaitan dengan Kejahatan"}]'::jsonb,
            15,
            'Karya komprehensif tentang kekerasan di sekolah masuk ke kelas ini.
Begitu juga kenakalan murid di sekolah, kenakalan siswa di sekolah, pelecehan seksual di sekolah.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '371.81'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '371.81',
            'Gerakan Murid, Gerakan Siswa',
            NULL,
            '371.81 Gerakan Murid, Gerakan Siswa',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '371.8' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Pendidikan"},{"type":"note","text":"Pemogokan murid, protes siswa, demonstrasi siswa, unjuk rasa siswa masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 370-379.pdf","page":16,"raw_title":"371.81 Gerakan Murid, Gerakan Siswa"}]'::jsonb,
            16,
            'Pemogokan murid, protes siswa, demonstrasi siswa, unjuk rasa siswa masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '371.82'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '371.82',
            'Murid Khusus, Sekolah untuk Siswa Khusus',
            NULL,
            '371.82 Murid Khusus, Sekolah untuk Siswa Khusus',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '371.8' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Pendidikan"},{"type":"exclusion_note","text":"Jangan digunakan untuk sekolah untuk anak berkebutuhan khusus; kelaskan di 371.9."}]'::jsonb,
            '[{"file":"Kelas 370-379.pdf","page":16,"raw_title":"371.82 Murid Khusus, Sekolah untuk Siswa Khusus"}]'::jsonb,
            16,
            'Jangan digunakan untuk sekolah untuk anak berkebutuhan khusus; kelaskan di 371.9.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '371.83'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '371.83',
            'Organisasi Murid, Organisasi Siswa, Organisasi Pelajar',
            NULL,
            '371.83 Organisasi Murid, Organisasi Siswa, Organisasi Pelajar',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '371.8' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Pendidikan"},{"type":"note","text":"Organisasi Siswa Intra Sekolah/OSIS masuk ke kelas ini."},{"type":"note","text":"Begitu juga organisasi alumni sekolah, organisasi alumnus sekolah."}]'::jsonb,
            '[{"file":"Kelas 370-379.pdf","page":16,"raw_title":"371.83 Organisasi Murid, Organisasi Siswa, Organisasi Pelajar"}]'::jsonb,
            16,
            'Organisasi Siswa Intra Sekolah/OSIS masuk ke kelas ini.
Begitu juga organisasi alumni sekolah, organisasi alumnus sekolah.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '371.87'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '371.87',
            'Perumahan dan Transportasi Murid',
            NULL,
            '371.87 Perumahan dan Transportasi Murid',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '371.8' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Pendidikan"},{"type":"note","text":"Pemondokan siswa, asrama siswa, transportasi siswa menuju sekolah masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 370-379.pdf","page":16,"raw_title":"371.87 Perumahan dan Transportasi Murid"}]'::jsonb,
            16,
            'Pemondokan siswa, asrama siswa, transportasi siswa menuju sekolah masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '371.89'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '371.89',
            'Aneka Ragam Kegiatan Murid, Aneka Ragam Kegiatan Siswa',
            NULL,
            '371.89 Aneka Ragam Kegiatan Murid, Aneka Ragam Kegiatan Siswa',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '371.8' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Pendidikan"},{"type":"note","text":"Lomba-lomba, perlombaan, kompetisi antarsiswa masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 370-379.pdf","page":16,"raw_title":"371.89 Aneka Ragam Kegiatan Murid, Aneka Ragam Kegiatan Siswa"}]'::jsonb,
            16,
            'Lomba-lomba, perlombaan, kompetisi antarsiswa masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '371.91'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '371.91',
            'Pendidikan Khusus untuk Disabilitas, Pendidikan Khusus untuk Difabel',
            NULL,
            '371.91 Pendidikan Khusus untuk Disabilitas, Pendidikan Khusus untuk Difabel',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '371.9' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Pendidikan"},{"type":"note","text":"Pendidikan khusus untuk penyandang cacat fisik, pendidikan untuk anak cacat, pendidikan untuk tuna netra, pendidikan untuk tuna"},{"type":"note","text":"rungu masuk ke kelas ini."},{"type":"note","text":"Begitu juga pendidikan untuk anak yang mengalami kerusakan otak."}]'::jsonb,
            '[{"file":"Kelas 370-379.pdf","page":17,"raw_title":"371.91 Pendidikan Khusus untuk Disabilitas, Pendidikan Khusus untuk Difabel"}]'::jsonb,
            17,
            'Pendidikan khusus untuk penyandang cacat fisik, pendidikan untuk anak cacat, pendidikan untuk tuna netra, pendidikan untuk tuna
rungu masuk ke kelas ini.
Begitu juga pendidikan untuk anak yang mengalami kerusakan otak.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '371.92'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '371.92',
            'Pendidikan Khusus untuk Penyandang Cacat Mental',
            NULL,
            '371.92 Pendidikan Khusus untuk Penyandang Cacat Mental',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '371.9' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Pendidikan"},{"type":"note","text":"Pendidikan untuk penyandang keterbelakangan mental, pendidikan untuk tuna grahita masuk ke kelas ini."},{"type":"note","text":"Begitu juga pendidikan untuk anak yang mengalami gangguan perkembangan."},{"type":"exclusion_note","text":"Jangan digunakan untuk pendidikan khusus untuk anak dengan gangguan mental; kelaskan di 371.94."}]'::jsonb,
            '[{"file":"Kelas 370-379.pdf","page":17,"raw_title":"371.92 Pendidikan Khusus untuk Penyandang Cacat Mental"}]'::jsonb,
            17,
            'Pendidikan untuk penyandang keterbelakangan mental, pendidikan untuk tuna grahita masuk ke kelas ini.
Begitu juga pendidikan untuk anak yang mengalami gangguan perkembangan.
Jangan digunakan untuk pendidikan khusus untuk anak dengan gangguan mental; kelaskan di 371.94.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '371.93'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '371.93',
            'Pendidikan Khusus untuk Anak Nakal',
            NULL,
            '371.93 Pendidikan Khusus untuk Anak Nakal',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '371.9' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Pendidikan"},{"type":"note","text":"Pendidikan untuk anak bermasalah masuk ke kelas ini."},{"type":"note","text":"Begitu juga anak yang sulit menyesuaikan diri."}]'::jsonb,
            '[{"file":"Kelas 370-379.pdf","page":17,"raw_title":"371.93 Pendidikan Khusus untuk Anak Nakal"}]'::jsonb,
            17,
            'Pendidikan untuk anak bermasalah masuk ke kelas ini.
Begitu juga anak yang sulit menyesuaikan diri.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '371.94'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '371.94',
            'Pendidikan Khusus untuk Anak dengan Gangguan Emosi',
            NULL,
            '371.94 Pendidikan Khusus untuk Anak dengan Gangguan Emosi',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '371.9' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Pendidikan"},{"type":"note","text":"Pendidikan untuk anak hiperaktif, pendidikan untuk anak autis, pendidikan untuk anak dengan gangguan kurang perhatian, pendidikan"},{"type":"note","text":"untuk anak dengan gangguan mental masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 370-379.pdf","page":17,"raw_title":"371.94 Pendidikan Khusus untuk Anak dengan Gangguan Emosi"}]'::jsonb,
            17,
            'Pendidikan untuk anak hiperaktif, pendidikan untuk anak autis, pendidikan untuk anak dengan gangguan kurang perhatian, pendidikan
untuk anak dengan gangguan mental masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '371.95'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '371.95',
            'Pendidikan Khusus untuk Anak Berbakat',
            NULL,
            '371.95 Pendidikan Khusus untuk Anak Berbakat',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '371.9' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Pendidikan"},{"type":"note","text":"Pendidikan khusus untuk anak jenius masuk ke kelas ini."},{"type":"note","text":"Pendidikan Dasar"}]'::jsonb,
            '[{"file":"Kelas 370-379.pdf","page":17,"raw_title":"371.95 Pendidikan Khusus untuk Anak Berbakat"}]'::jsonb,
            17,
            'Pendidikan khusus untuk anak jenius masuk ke kelas ini.
Pendidikan Dasar'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '371.102'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '371.102',
            'Aktivitas Pembelajaran, Aktivitas Pengajaran',
            NULL,
            '371.102 Aktivitas Pembelajaran, Aktivitas Pengajaran',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '371.1' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Pendidikan"},{"type":"note","text":"Kegiatan pembelajaran, kegiatan pengajaran, kegiatan belajar mengajar/KBM masuk ke kelas ini."},{"type":"note","text":"Begitu juga mentoring, kegiatan sekolah pada umumnya, pelajaran daring."}]'::jsonb,
            '[{"file":"Kelas 370-379.pdf","page":6,"raw_title":"371.102 Aktivitas Pembelajaran, Aktivitas Pengajaran"}]'::jsonb,
            6,
            'Kegiatan pembelajaran, kegiatan pengajaran, kegiatan belajar mengajar/KBM masuk ke kelas ini.
Begitu juga mentoring, kegiatan sekolah pada umumnya, pelajaran daring.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '371.144'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '371.144',
            'Evaluasi Guru, Penilaian Guru',
            NULL,
            '371.144 Evaluasi Guru, Penilaian Guru',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '371.14' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Pendidikan"}]'::jsonb,
            '[{"file":"Kelas 370-379.pdf","page":7,"raw_title":"371.144 Evaluasi Guru, Penilaian Guru"}]'::jsonb,
            7,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '371.148'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '371.148',
            'Tim Pengajar, Kelompok Guru, Kelompok Pengajar',
            NULL,
            '371.148 Tim Pengajar, Kelompok Guru, Kelompok Pengajar',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '371.14' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Pendidikan"},{"type":"note","text":"Kelompok Kerja Guru/KKG masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 370-379.pdf","page":7,"raw_title":"371.148 Tim Pengajar, Kelompok Guru, Kelompok Pengajar"}]'::jsonb,
            7,
            'Kelompok Kerja Guru/KKG masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '371.192'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '371.192',
            'Hubungan Sekolah dengan Orangtua Murid',
            NULL,
            '371.192 Hubungan Sekolah dengan Orangtua Murid',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '371.19' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Pendidikan"},{"type":"note","text":"Komite sekolah, komite pendidikan masuk ke kelas ini."},{"type":"exclusion_note","text":"Jangan digunakan untuk karya komprehensif tentang murid; kelaskan di 371.8."}]'::jsonb,
            '[{"file":"Kelas 370-379.pdf","page":7,"raw_title":"371.192 Hubungan Sekolah dengan Orangtua Murid"}]'::jsonb,
            7,
            'Komite sekolah, komite pendidikan masuk ke kelas ini.
Jangan digunakan untuk karya komprehensif tentang murid; kelaskan di 371.8.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '371.201'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '371.201',
            'Manajemen Personalia Sekolah',
            NULL,
            '371.201 Manajemen Personalia Sekolah',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '371.2' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Pendidikan"}]'::jsonb,
            '[{"file":"Kelas 370-379.pdf","page":7,"raw_title":"371.201 Manajemen Personalia Sekolah"}]'::jsonb,
            7,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '371.203'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '371.203',
            'Pengawas Sekolah, Penilik Sekolah',
            NULL,
            '371.203 Pengawas Sekolah, Penilik Sekolah',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '371.2' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Pendidikan"}]'::jsonb,
            '[{"file":"Kelas 370-379.pdf","page":8,"raw_title":"371.203 Pengawas Sekolah, Penilik Sekolah"}]'::jsonb,
            8,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '371.206'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '371.206',
            'Keuangan Sekolah, Finansial Sekolah',
            NULL,
            '371.206 Keuangan Sekolah, Finansial Sekolah',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '371.2' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Pendidikan"}]'::jsonb,
            '[{"file":"Kelas 370-379.pdf","page":8,"raw_title":"371.206 Keuangan Sekolah, Finansial Sekolah"}]'::jsonb,
            8,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '371.207'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '371.207',
            'Perencanaan Pengembangan Sekolah',
            NULL,
            '371.207 Perencanaan Pengembangan Sekolah',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '371.2' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Pendidikan"}]'::jsonb,
            '[{"file":"Kelas 370-379.pdf","page":8,"raw_title":"371.207 Perencanaan Pengembangan Sekolah"}]'::jsonb,
            8,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '371.219'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '371.219',
            'Pendaftaran Sekolah',
            NULL,
            '371.219 Pendaftaran Sekolah',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '371.21' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Pendidikan"}]'::jsonb,
            '[{"file":"Kelas 370-379.pdf","page":8,"raw_title":"371.219 Pendaftaran Sekolah"}]'::jsonb,
            8,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '371.223'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '371.223',
            'Beasiswa Sekolah',
            NULL,
            '371.223 Beasiswa Sekolah',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '371.22' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Pendidikan"},{"type":"note","text":"Dana hibah pendidikan masuk ke kelas ini."},{"type":"exclusion_note","text":"Jangan digunakan untuk beasiswa mahasiswa; kelaskan di 378.34."}]'::jsonb,
            '[{"file":"Kelas 370-379.pdf","page":9,"raw_title":"371.223 Beasiswa Sekolah"}]'::jsonb,
            9,
            'Dana hibah pendidikan masuk ke kelas ini.
Jangan digunakan untuk beasiswa mahasiswa; kelaskan di 378.34.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '371.227'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '371.227',
            'Kerjasama Pendidikan, Kerjasama Antarsekolah',
            NULL,
            '371.227 Kerjasama Pendidikan, Kerjasama Antarsekolah',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '371.22' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Pendidikan"},{"type":"note","text":"Program magang masuk ke kelas ini."},{"type":"note","text":"Begitu juga koperasi sekolah."}]'::jsonb,
            '[{"file":"Kelas 370-379.pdf","page":9,"raw_title":"371.227 Kerjasama Pendidikan, Kerjasama Antarsekolah"}]'::jsonb,
            9,
            'Program magang masuk ke kelas ini.
Begitu juga koperasi sekolah.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '371.262'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '371.262',
            'Ujian Standar, Tes Standar, Penilaian Tes Pendidikan',
            NULL,
            '371.262 Ujian Standar, Tes Standar, Penilaian Tes Pendidikan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '371.26' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Pendidikan"},{"type":"note","text":"Asesmen pendidikan, asesmen pembelajaran, evaluasi pendidikan masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 370-379.pdf","page":9,"raw_title":"371.262 Ujian Standar, Tes Standar, Penilaian Tes Pendidikan"}]'::jsonb,
            9,
            'Asesmen pendidikan, asesmen pembelajaran, evaluasi pendidikan masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '371.272'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '371.272',
            'Sistem Penilaian',
            NULL,
            '371.272 Sistem Penilaian',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '371.27' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Pendidikan"},{"type":"note","text":"Rapor, laporan nilai masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 370-379.pdf","page":10,"raw_title":"371.272 Sistem Penilaian"}]'::jsonb,
            10,
            'Rapor, laporan nilai masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '371.333'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '371.333',
            'Alat Bantu Pembelajaran Menggunakan Audio',
            NULL,
            '371.333 Alat Bantu Pembelajaran Menggunakan Audio',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '371.33' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Pendidikan"},{"type":"note","text":"Pengajaran menggunakan radio, pengajaran menggunakan rekaman suara masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 370-379.pdf","page":11,"raw_title":"371.333 Alat Bantu Pembelajaran Menggunakan Audio"}]'::jsonb,
            11,
            'Pengajaran menggunakan radio, pengajaran menggunakan rekaman suara masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '371.334'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '371.334',
            'Alat Bantu Pembelajaran Menggunakan Komputer',
            NULL,
            '371.334 Alat Bantu Pembelajaran Menggunakan Komputer',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '371.33' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Pendidikan"},{"type":"note","text":"Karya komprehensif tentang pembelajaran berbasis komputer, instruksi berbantuan komputer/CAI masuk ke kelas ini."},{"type":"note","text":"Begitu juga pembelajaran elektronik/e-learning."},{"type":"note","text":"Begitu juga pengajaran berbasis komputer, pengajaran berbasis teknologi informasi."}]'::jsonb,
            '[{"file":"Kelas 370-379.pdf","page":11,"raw_title":"371.334 Alat Bantu Pembelajaran Menggunakan Komputer"}]'::jsonb,
            11,
            'Karya komprehensif tentang pembelajaran berbasis komputer, instruksi berbantuan komputer/CAI masuk ke kelas ini.
Begitu juga pembelajaran elektronik/e-learning.
Begitu juga pengajaran berbasis komputer, pengajaran berbasis teknologi informasi.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '371.335'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '371.335',
            'Alat Bantu Pembelajaran Menggunakan Audiovisual',
            NULL,
            '371.335 Alat Bantu Pembelajaran Menggunakan Audiovisual',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '371.33' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Pendidikan"},{"type":"note","text":"Pengajaran menggunakan media pandang dengar masuk ke kelas ini."},{"type":"note","text":"Begitu juga pengajaran menggunakan slide, pengajaran menggunakan televisi, pengajaran menggunakan film."}]'::jsonb,
            '[{"file":"Kelas 370-379.pdf","page":11,"raw_title":"371.335 Alat Bantu Pembelajaran Menggunakan Audiovisual"}]'::jsonb,
            11,
            'Pengajaran menggunakan media pandang dengar masuk ke kelas ini.
Begitu juga pengajaran menggunakan slide, pengajaran menggunakan televisi, pengajaran menggunakan film.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '371.337'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '371.337',
            'Alat Bantu Pembelajaran Menggunakan Permainan',
            NULL,
            '371.337 Alat Bantu Pembelajaran Menggunakan Permainan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '371.33' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Pendidikan"},{"type":"note","text":"Pengajaran menggunakan mainan, bermain sambil belajar masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 370-379.pdf","page":11,"raw_title":"371.337 Alat Bantu Pembelajaran Menggunakan Permainan"}]'::jsonb,
            11,
            'Pengajaran menggunakan mainan, bermain sambil belajar masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '371.356'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '371.356',
            'Metode Pendidikan dengan Korespondensi',
            NULL,
            '371.356 Metode Pendidikan dengan Korespondensi',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '371.35' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Pendidikan"}]'::jsonb,
            '[{"file":"Kelas 370-379.pdf","page":12,"raw_title":"371.356 Metode Pendidikan dengan Korespondensi"}]'::jsonb,
            12,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '371.358'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '371.358',
            'Alat Bantu Pembelajaran Menggunakan Telekonferensi',
            NULL,
            '371.358 Alat Bantu Pembelajaran Menggunakan Telekonferensi',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '371.35' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Pendidikan"},{"type":"note","text":"Pengajaran menggunakan telekonferens, pengajaran menggunakan media massa masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 370-379.pdf","page":12,"raw_title":"371.358 Alat Bantu Pembelajaran Menggunakan Telekonferensi"}]'::jsonb,
            12,
            'Pengajaran menggunakan telekonferens, pengajaran menggunakan media massa masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '371.391'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '371.391',
            'Metode Pembelajaran Waldorf, Metode Pengajaran Waldorf',
            NULL,
            '371.391 Metode Pembelajaran Waldorf, Metode Pengajaran Waldorf',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '371.39' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Pendidikan"}]'::jsonb,
            '[{"file":"Kelas 370-379.pdf","page":12,"raw_title":"371.391 Metode Pembelajaran Waldorf, Metode Pengajaran Waldorf"}]'::jsonb,
            12,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '371.392'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '371.392',
            'Metode Pembelajaran Montessori, Metode Pengajaran Montessori',
            NULL,
            '371.392 Metode Pembelajaran Montessori, Metode Pengajaran Montessori',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '371.39' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Pendidikan"}]'::jsonb,
            '[{"file":"Kelas 370-379.pdf","page":12,"raw_title":"371.392 Metode Pembelajaran Montessori, Metode Pengajaran Montessori"}]'::jsonb,
            12,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '371.393'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '371.393',
            'Metode Pembelajaran Modifikasi Perilaku, Metode Pengajaran Modifikasi Perilaku',
            NULL,
            '371.393 Metode Pembelajaran Modifikasi Perilaku, Metode Pengajaran Modifikasi Perilaku',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '371.39' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Pendidikan"}]'::jsonb,
            '[{"file":"Kelas 370-379.pdf","page":12,"raw_title":"371.393 Metode Pembelajaran Modifikasi Perilaku, Metode Pengajaran Modifikasi Perilaku"}]'::jsonb,
            12,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '371.394'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '371.394',
            'Belajar Perorangan',
            NULL,
            '371.394 Belajar Perorangan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '371.39' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Pendidikan"},{"type":"note","text":"Autodidak/otodidak, belajar mandiri, tutorial, ceramah, honoris causa masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 370-379.pdf","page":12,"raw_title":"371.394 Belajar Perorangan"}]'::jsonb,
            12,
            'Autodidak/otodidak, belajar mandiri, tutorial, ceramah, honoris causa masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '371.395'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '371.395',
            'Kelompok Belajar dalam Kelas',
            NULL,
            '371.395 Kelompok Belajar dalam Kelas',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '371.39' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Pendidikan"},{"type":"note","text":"Kegiatan pembelajaran yang dibagi menjadi kelompok di dalam kelas, namun tetap di bawah arahan guru."}]'::jsonb,
            '[{"file":"Kelas 370-379.pdf","page":12,"raw_title":"371.395 Kelompok Belajar dalam Kelas"}]'::jsonb,
            12,
            'Kegiatan pembelajaran yang dibagi menjadi kelompok di dalam kelas, namun tetap di bawah arahan guru.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '371.396'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '371.396',
            'Metode Lektoral',
            NULL,
            '371.396 Metode Lektoral',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '371.39' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Pendidikan"}]'::jsonb,
            '[{"file":"Kelas 370-379.pdf","page":13,"raw_title":"371.396 Metode Lektoral"}]'::jsonb,
            13,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '371.397'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '371.397',
            'Metode Simulasi',
            NULL,
            '371.397 Metode Simulasi',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '371.39' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Pendidikan"},{"type":"note","text":"Pengajaran dengan simulasi masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 370-379.pdf","page":13,"raw_title":"371.397 Metode Simulasi"}]'::jsonb,
            13,
            'Pengajaran dengan simulasi masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '371.399'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '371.399',
            'Pengajaran dengan Metode Drama',
            NULL,
            '371.399 Pengajaran dengan Metode Drama',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '371.39' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Pendidikan"},{"type":"note","text":"Pembelajaran dengan bercerita dan mendongeng masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 370-379.pdf","page":13,"raw_title":"371.399 Pengajaran dengan Metode Drama"}]'::jsonb,
            13,
            'Pembelajaran dengan bercerita dan mendongeng masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '371.621'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '371.621',
            'Ruang Pembelajaran, Ruang Kelas',
            NULL,
            '371.621 Ruang Pembelajaran, Ruang Kelas',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '371.62' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Pendidikan"}]'::jsonb,
            '[{"file":"Kelas 370-379.pdf","page":14,"raw_title":"371.621 Ruang Pembelajaran, Ruang Kelas"}]'::jsonb,
            14,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '371.623'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '371.623',
            'Laboratorium Sekolah',
            NULL,
            '371.623 Laboratorium Sekolah',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '371.62' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Pendidikan"}]'::jsonb,
            '[{"file":"Kelas 370-379.pdf","page":14,"raw_title":"371.623 Laboratorium Sekolah"}]'::jsonb,
            14,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '371.625'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '371.625',
            'Fasilitas Sekolah Selain untuk Pembelajaran',
            NULL,
            '371.625 Fasilitas Sekolah Selain untuk Pembelajaran',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '371.62' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Pendidikan"}]'::jsonb,
            '[{"file":"Kelas 370-379.pdf","page":14,"raw_title":"371.625 Fasilitas Sekolah Selain untuk Pembelajaran"}]'::jsonb,
            14,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '371.0712'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '371.0712',
            'Sekolah Katolik',
            NULL,
            '371.0712 Sekolah Katolik',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '371.07' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Pendidikan"}]'::jsonb,
            '[{"file":"Kelas 370-379.pdf","page":5,"raw_title":"371.0712 Sekolah Katolik"}]'::jsonb,
            5,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '371.0714'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '371.0714',
            'Sekolah Kristen Protestan',
            NULL,
            '371.0714 Sekolah Kristen Protestan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '371.07' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Pendidikan"}]'::jsonb,
            '[{"file":"Kelas 370-379.pdf","page":5,"raw_title":"371.0714 Sekolah Kristen Protestan"}]'::jsonb,
            5,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '371.782'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '371.782',
            'Pencegahan Kejahatan di Sekolah',
            NULL,
            '371.782 Pencegahan Kejahatan di Sekolah',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '371.78' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Pendidikan"}]'::jsonb,
            '[{"file":"Kelas 370-379.pdf","page":15,"raw_title":"371.782 Pencegahan Kejahatan di Sekolah"}]'::jsonb,
            15,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '371.805'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '371.805',
            'Terbitan Berkala Murid, Publikasi Siswa',
            NULL,
            '371.805 Terbitan Berkala Murid, Publikasi Siswa',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '371.8' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Pendidikan"},{"type":"note","text":"Jurnalisme murid, jurnalistik siswa masuk ke kelas ini."},{"type":"note","text":"Begitu juga majalah dinding."}]'::jsonb,
            '[{"file":"Kelas 370-379.pdf","page":15,"raw_title":"371.805 Terbitan Berkala Murid, Publikasi Siswa"}]'::jsonb,
            15,
            'Jurnalisme murid, jurnalistik siswa masuk ke kelas ini.
Begitu juga majalah dinding.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '371.1022'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '371.1022',
            'Komunikasi Dalam Aktivitas Pembelajaran, Komunikasi Dalam Aktivitas Pengajaran',
            NULL,
            '371.1022 Komunikasi Dalam Aktivitas Pembelajaran, Komunikasi Dalam Aktivitas Pengajaran',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '371.102' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Pendidikan"}]'::jsonb,
            '[{"file":"Kelas 370-379.pdf","page":6,"raw_title":"371.1022 Komunikasi Dalam Aktivitas Pembelajaran, Komunikasi Dalam Aktivitas Pengajaran"}]'::jsonb,
            6,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '371.1023'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '371.1023',
            'Hubungan Guru dan Murid',
            NULL,
            '371.1023 Hubungan Guru dan Murid',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '371.102' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Pendidikan"},{"type":"note","text":"Hubungan antara guru dan siswa masuk ke kelas ini."},{"type":"exclusion_note","text":"Jangan digunakan untuk karya komprehensif tentang murid; kelaskan di 371.8."}]'::jsonb,
            '[{"file":"Kelas 370-379.pdf","page":6,"raw_title":"371.1023 Hubungan Guru dan Murid"}]'::jsonb,
            6,
            'Hubungan antara guru dan siswa masuk ke kelas ini.
Jangan digunakan untuk karya komprehensif tentang murid; kelaskan di 371.8.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '371.1024'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '371.1024',
            'Manajemen Kelas, Pengaturan Kelas',
            NULL,
            '371.1024 Manajemen Kelas, Pengaturan Kelas',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '371.102' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Pendidikan"},{"type":"note","text":"Disiplin kelas masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 370-379.pdf","page":6,"raw_title":"371.1024 Manajemen Kelas, Pengaturan Kelas"}]'::jsonb,
            6,
            'Disiplin kelas masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '371.2011'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '371.2011',
            'Staf Administrasi Sekolah, Petugas Administrasi Sekolah',
            NULL,
            '371.2011 Staf Administrasi Sekolah, Petugas Administrasi Sekolah',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '371.201' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Pendidikan"},{"type":"note","text":"Pegawai tata usaha sekolah, administrator sekolah, operator sekolah masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 370-379.pdf","page":8,"raw_title":"371.2011 Staf Administrasi Sekolah, Petugas Administrasi Sekolah"}]'::jsonb,
            8,
            'Pegawai tata usaha sekolah, administrator sekolah, operator sekolah masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '371.2012'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '371.2012',
            'Kepala Sekolah',
            NULL,
            '371.2012 Kepala Sekolah',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '371.201' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Pendidikan"}]'::jsonb,
            '[{"file":"Kelas 370-379.pdf","page":8,"raw_title":"371.2012 Kepala Sekolah"}]'::jsonb,
            8,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '371.2912'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '371.2912',
            'Kelulusan Murid, Kelulusan Siswa',
            NULL,
            '371.2912 Kelulusan Murid, Kelulusan Siswa',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '371.29' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Pendidikan"},{"type":"exclusion_note","text":"Jangan digunakan untuk karya komprehensif tentang murid atau siswa; kelaskan di 371.8."}]'::jsonb,
            '[{"file":"Kelas 370-379.pdf","page":10,"raw_title":"371.2912 Kelulusan Murid, Kelulusan Siswa"}]'::jsonb,
            10,
            'Jangan digunakan untuk karya komprehensif tentang murid atau siswa; kelaskan di 371.8.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '371.2913'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '371.2913',
            'Murid Putus Sekolah, Siswa Putus Sekolah, Anak Putus Sekolah',
            NULL,
            '371.2913 Murid Putus Sekolah, Siswa Putus Sekolah, Anak Putus Sekolah',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '371.29' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Pendidikan"},{"type":"exclusion_note","text":"Jangan digunakan untuk karya komprehensif tentang murid atau siswa; kelaskan di 371.8."}]'::jsonb,
            '[{"file":"Kelas 370-379.pdf","page":10,"raw_title":"371.2913 Murid Putus Sekolah, Siswa Putus Sekolah, Anak Putus Sekolah"}]'::jsonb,
            10,
            'Jangan digunakan untuk karya komprehensif tentang murid atau siswa; kelaskan di 371.8.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '371.8019'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '371.8019',
            'Psikologi Anak Didik, Psikologi Murid, Psikologi Siswa, Psikologi Pelajar',
            NULL,
            '371.8019 Psikologi Anak Didik, Psikologi Murid, Psikologi Siswa, Psikologi Pelajar',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '371.8' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Pendidikan"}]'::jsonb,
            '[{"file":"Kelas 370-379.pdf","page":15,"raw_title":"371.8019 Psikologi Anak Didik, Psikologi Murid, Psikologi Siswa, Psikologi Pelajar"}]'::jsonb,
            15,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '371.14124'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '371.14124',
            'Tenaga Pengajar Sukarela, Guru Sukarela',
            NULL,
            '371.14124 Tenaga Pengajar Sukarela, Guru Sukarela',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '371.14' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Pendidikan"},{"type":"note","text":"Guru honorer masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 370-379.pdf","page":7,"raw_title":"371.14124 Tenaga Pengajar Sukarela, Guru Sukarela"}]'::jsonb,
            7,
            'Guru honorer masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '371.30281'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '371.30281',
            'Teknik Belajar',
            NULL,
            '371.30281 Teknik Belajar',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '371.3' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Pendidikan"},{"type":"note","text":"Buku laporan, pekerjaan rumah/pe-er, catatan pelajaran masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 370-379.pdf","page":10,"raw_title":"371.30281 Teknik Belajar"}]'::jsonb,
            10,
            'Buku laporan, pekerjaan rumah/pe-er, catatan pelajaran masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '371.219598'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '371.219598',
            'Pendaftaran Sekolah di Indonesia',
            NULL,
            '371.219598 Pendaftaran Sekolah di Indonesia',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '371.219' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Pendidikan"},{"type":"note","text":"Tambahkan pada nomor dasar 371.219 notasi dari Tabel 2 Perluasan Wilayah Indonesia untuk lokasi yang lebih rinci."},{"type":"example","text":"Contoh: pendaftaran sekolah di Kota Malang 371.2195982822."}]'::jsonb,
            '[{"file":"Kelas 370-379.pdf","page":8,"raw_title":"371.219598 Pendaftaran Sekolah di Indonesia"}]'::jsonb,
            8,
            'Tambahkan pada nomor dasar 371.219 notasi dari Tabel 2 Perluasan Wilayah Indonesia untuk lokasi yang lebih rinci.
Contoh: pendaftaran sekolah di Kota Malang 371.2195982822.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '371.1409598'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '371.1409598',
            'Organisasi Guru di Indonesia',
            NULL,
            '371.1409598 Organisasi Guru di Indonesia',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '371.14' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Pendidikan"},{"type":"note","text":"Persatuan Guru Republik Indonesia/PGRI masuk ke kelas ini."},{"type":"note","text":"Tambahkan pada nomor dasar 371.1409 notasi dari Tabel 2 Perluasan Wilayah Indonesia untuk lokasi yang lebih rinci."},{"type":"example","text":"Contoh: Persatuan Guru Republik Indonesia cabang Kabupaten Magetan 371.14095982835."}]'::jsonb,
            '[{"file":"Kelas 370-379.pdf","page":7,"raw_title":"371.1409598 Organisasi Guru di Indonesia"}]'::jsonb,
            7,
            'Persatuan Guru Republik Indonesia/PGRI masuk ke kelas ini.
Tambahkan pada nomor dasar 371.1409 notasi dari Tabel 2 Perluasan Wilayah Indonesia untuk lokasi yang lebih rinci.
Contoh: Persatuan Guru Republik Indonesia cabang Kabupaten Magetan 371.14095982835.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '372.19'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '372.19',
            'Kurikulum Pendidikan Dasar',
            NULL,
            '372.19 Kurikulum Pendidikan Dasar',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '372.1' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Pendidikan"},{"type":"note","text":"Pendidikan dasar dalam bidang studi masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 370-379.pdf","page":18,"raw_title":"372.19 Kurikulum Pendidikan Dasar"}]'::jsonb,
            18,
            'Pendidikan dasar dalam bidang studi masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '372.21'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '372.21',
            'Pendidikan Prasekolah',
            NULL,
            '372.21 Pendidikan Prasekolah',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '372.2' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Pendidikan"},{"type":"note","text":"Pendidikan pra sekolah, pendidikan anak usia dini/PAUD, kelompok bermain/PG masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 370-379.pdf","page":18,"raw_title":"372.21 Pendidikan Prasekolah"}]'::jsonb,
            18,
            'Pendidikan pra sekolah, pendidikan anak usia dini/PAUD, kelompok bermain/PG masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '372.34'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '372.34',
            'Komputer untuk Pendidikan Dasar, Perpustakaan untuk Pendidikan Dasar, Ilmu Informasi untuk Pendidikan Dasar',
            NULL,
            '372.34 Komputer untuk Pendidikan Dasar, Perpustakaan untuk Pendidikan Dasar, Ilmu Informasi untuk Pendidikan Dasar',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '372.3' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Pendidikan"},{"type":"note","text":"Literasi digital untuk pendidikan dasar masuk ke kelas ini."},{"type":"note","text":"Begitu juga literasi informasi untuk pendidikan dasar."},{"type":"note","text":"Begitu juga teknologi informasi untuk sekolah dasar."}]'::jsonb,
            '[{"file":"Kelas 370-379.pdf","page":19,"raw_title":"372.34 Komputer untuk Pendidikan Dasar, Perpustakaan untuk Pendidikan Dasar, Ilmu Informasi untuk Pendidikan Dasar"}]'::jsonb,
            19,
            'Literasi digital untuk pendidikan dasar masuk ke kelas ini.
Begitu juga literasi informasi untuk pendidikan dasar.
Begitu juga teknologi informasi untuk sekolah dasar.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '372.35'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '372.35',
            'Sains untuk Pendidikan Dasar, Sains dan Teknologi untuk Pendidikan Dasar',
            NULL,
            '372.35 Sains untuk Pendidikan Dasar, Sains dan Teknologi untuk Pendidikan Dasar',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '372.3' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Pendidikan"},{"type":"exclusion_note","text":"Jangan digunakan untuk teknologi untuk pendidikan dasar; kelaskan di 372.358."}]'::jsonb,
            '[{"file":"Kelas 370-379.pdf","page":19,"raw_title":"372.35 Sains untuk Pendidikan Dasar, Sains dan Teknologi untuk Pendidikan Dasar"}]'::jsonb,
            19,
            'Jangan digunakan untuk teknologi untuk pendidikan dasar; kelaskan di 372.358.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '372.37'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '372.37',
            'Kesehatan Pribadi untuk Pendidikan Dasar, Kemampuan Sosial untuk Pendidikan Dasar',
            NULL,
            '372.37 Kesehatan Pribadi untuk Pendidikan Dasar, Kemampuan Sosial untuk Pendidikan Dasar',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '372.3' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Pendidikan"},{"type":"note","text":"Keterampilan hidup untuk pendidikan dasar masuk ke kelas ini."},{"type":"note","text":"Begitu juga makanan, nutrisi dan gizi untuk pendidikan dasar."},{"type":"note","text":"Begitu juga pelajaran memasak untuk pendidikan dasar."}]'::jsonb,
            '[{"file":"Kelas 370-379.pdf","page":19,"raw_title":"372.37 Kesehatan Pribadi untuk Pendidikan Dasar, Kemampuan Sosial untuk Pendidikan Dasar"}]'::jsonb,
            19,
            'Keterampilan hidup untuk pendidikan dasar masuk ke kelas ini.
Begitu juga makanan, nutrisi dan gizi untuk pendidikan dasar.
Begitu juga pelajaran memasak untuk pendidikan dasar.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '372.41'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '372.41',
            'Bahan Pengajaran Membaca, Kesiapan Membaca',
            NULL,
            '372.41 Bahan Pengajaran Membaca, Kesiapan Membaca',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '372.4' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Pendidikan"},{"type":"note","text":"Metode mengajar membaca masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 370-379.pdf","page":20,"raw_title":"372.41 Bahan Pengajaran Membaca, Kesiapan Membaca"}]'::jsonb,
            20,
            'Metode mengajar membaca masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '372.42'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '372.42',
            'Motivasi Membaca untuk Pendidikan Dasar',
            NULL,
            '372.42 Motivasi Membaca untuk Pendidikan Dasar',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '372.4' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Pendidikan"},{"type":"note","text":"Minat baca untuk pendidikan dasar masuk ke kelas ini."},{"type":"note","text":"Begitu juga program membaca di sekolah."}]'::jsonb,
            '[{"file":"Kelas 370-379.pdf","page":20,"raw_title":"372.42 Motivasi Membaca untuk Pendidikan Dasar"}]'::jsonb,
            20,
            'Minat baca untuk pendidikan dasar masuk ke kelas ini.
Begitu juga program membaca di sekolah.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '372.43'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '372.43',
            'Perbaikan Membaca',
            NULL,
            '372.43 Perbaikan Membaca',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '372.4' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Pendidikan"},{"type":"note","text":"Kegagalan membaca, kesulitan membaca masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 370-379.pdf","page":20,"raw_title":"372.43 Perbaikan Membaca"}]'::jsonb,
            20,
            'Kegagalan membaca, kesulitan membaca masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '372.44'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '372.44',
            'Pengembangan Kosakata untuk Pendidikan Dasar',
            NULL,
            '372.44 Pengembangan Kosakata untuk Pendidikan Dasar',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '372.4' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Pendidikan"},{"type":"note","text":"Pengembangan dan pengayaan kosakata untuk pendidikan dasar masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 370-379.pdf","page":20,"raw_title":"372.44 Pengembangan Kosakata untuk Pendidikan Dasar"}]'::jsonb,
            20,
            'Pengembangan dan pengayaan kosakata untuk pendidikan dasar masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '372.45'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '372.45',
            'Strategi Keterampilan Membaca',
            NULL,
            '372.45 Strategi Keterampilan Membaca',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '372.4' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Pendidikan"},{"type":"note","text":"Membaca lisan, membaca mandiri masuk ke kelas ini."},{"type":"note","text":"Begitu juga membaca cepat."}]'::jsonb,
            '[{"file":"Kelas 370-379.pdf","page":20,"raw_title":"372.45 Strategi Keterampilan Membaca"}]'::jsonb,
            20,
            'Membaca lisan, membaca mandiri masuk ke kelas ini.
Begitu juga membaca cepat.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '372.46'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '372.46',
            'Strategi Pengenalan Kata',
            NULL,
            '372.46 Strategi Pengenalan Kata',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '372.4' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Pendidikan"},{"type":"note","text":"Pelajaran alfabet untuk pendidikan dasar, memperkenalkan huruf untuk pendidikan dasar masuk ke kelas ini."},{"type":"note","text":"Begitu juga fonetik untuk pendidikan dasar."}]'::jsonb,
            '[{"file":"Kelas 370-379.pdf","page":20,"raw_title":"372.46 Strategi Pengenalan Kata"}]'::jsonb,
            20,
            'Pelajaran alfabet untuk pendidikan dasar, memperkenalkan huruf untuk pendidikan dasar masuk ke kelas ini.
Begitu juga fonetik untuk pendidikan dasar.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '372.47'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '372.47',
            'Strategi Membaca Komprehensif',
            NULL,
            '372.47 Strategi Membaca Komprehensif',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '372.4' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Pendidikan"}]'::jsonb,
            '[{"file":"Kelas 370-379.pdf","page":20,"raw_title":"372.47 Strategi Membaca Komprehensif"}]'::jsonb,
            20,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '372.62'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '372.62',
            'Kemampuan Lisan dan Tulisan untuk Pendidikan Dasar',
            NULL,
            '372.62 Kemampuan Lisan dan Tulisan untuk Pendidikan Dasar',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '372.6' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Pendidikan"},{"type":"note","text":"Kemampuan baca tulis untuk pendidikan dasar, latihan menulis untuk anak-anak, mengeja, menulis halus untuk pendidikan dasar"},{"type":"note","text":"masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 370-379.pdf","page":21,"raw_title":"372.62 Kemampuan Lisan dan Tulisan untuk Pendidikan Dasar"}]'::jsonb,
            21,
            'Kemampuan baca tulis untuk pendidikan dasar, latihan menulis untuk anak-anak, mengeja, menulis halus untuk pendidikan dasar
masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '372.64'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '372.64',
            'Kemampuan Kesusastraan untuk Pendidikan Dasar',
            NULL,
            '372.64 Kemampuan Kesusastraan untuk Pendidikan Dasar',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '372.6' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Pendidikan"}]'::jsonb,
            '[{"file":"Kelas 370-379.pdf","page":21,"raw_title":"372.64 Kemampuan Kesusastraan untuk Pendidikan Dasar"}]'::jsonb,
            21,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '372.65'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '372.65',
            'Pengajaran Bahasa Asing untuk Pendidikan Dasar',
            NULL,
            '372.65 Pengajaran Bahasa Asing untuk Pendidikan Dasar',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '372.6' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Pendidikan"}]'::jsonb,
            '[{"file":"Kelas 370-379.pdf","page":21,"raw_title":"372.65 Pengajaran Bahasa Asing untuk Pendidikan Dasar"}]'::jsonb,
            21,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '372.66'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '372.66',
            'Drama Sekolah, Sandiwara Sekolah, Teater Sekolah',
            NULL,
            '372.66 Drama Sekolah, Sandiwara Sekolah, Teater Sekolah',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '372.6' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Pendidikan"}]'::jsonb,
            '[{"file":"Kelas 370-379.pdf","page":21,"raw_title":"372.66 Drama Sekolah, Sandiwara Sekolah, Teater Sekolah"}]'::jsonb,
            21,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '372.83'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '372.83',
            'Pendidikan Dasar Kewarganegaraan',
            NULL,
            '372.83 Pendidikan Dasar Kewarganegaraan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '372.8' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Pendidikan"},{"type":"note","text":"Kewarganegaraan untuk sekolah dasar masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 370-379.pdf","page":21,"raw_title":"372.83 Pendidikan Dasar Kewarganegaraan"}]'::jsonb,
            21,
            'Kewarganegaraan untuk sekolah dasar masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '372.84'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '372.84',
            'Pelajaran Agama untuk Pendidikan Dasar',
            NULL,
            '372.84 Pelajaran Agama untuk Pendidikan Dasar',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '372.8' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Pendidikan"},{"type":"exclusion_note","text":"Jangan digunakan untuk pendidikan agama untuk anak di bawah naungan Gereja; kelaskan di 268."}]'::jsonb,
            '[{"file":"Kelas 370-379.pdf","page":21,"raw_title":"372.84 Pelajaran Agama untuk Pendidikan Dasar"}]'::jsonb,
            21,
            'Jangan digunakan untuk pendidikan agama untuk anak di bawah naungan Gereja; kelaskan di 268.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '372.86'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '372.86',
            'Pelajaran Jasmani, Gerak, dan Tari untuk Pendidikan Dasar',
            NULL,
            '372.86 Pelajaran Jasmani, Gerak, dan Tari untuk Pendidikan Dasar',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '372.8' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Pendidikan"},{"type":"note","text":"Olahraga untuk pendidikan dasar masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 370-379.pdf","page":22,"raw_title":"372.86 Pelajaran Jasmani, Gerak, dan Tari untuk Pendidikan Dasar"}]'::jsonb,
            22,
            'Olahraga untuk pendidikan dasar masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '372.87'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '372.87',
            'Pelajaran Musik untuk Pendidikan Dasar',
            NULL,
            '372.87 Pelajaran Musik untuk Pendidikan Dasar',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '372.8' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Pendidikan"}]'::jsonb,
            '[{"file":"Kelas 370-379.pdf","page":22,"raw_title":"372.87 Pelajaran Musik untuk Pendidikan Dasar"}]'::jsonb,
            22,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '372.89'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '372.89',
            'Pelajaran Sejarah dan Geografi untuk Pendidikan Dasar',
            NULL,
            '372.89 Pelajaran Sejarah dan Geografi untuk Pendidikan Dasar',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '372.8' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Pendidikan"},{"type":"note","text":"Sejarah dan geografi untuk pendidikan dasar atau sejarah untuk pendidikan dasar saja masuk ke kelas ini."},{"type":"note","text":"Ilmu pengetahuan sosial untuk pendidikan dasar, studi sosial untuk pendidikan dasar masuk ke kelas ini."},{"type":"exclusion_note","text":"Jangan digunakan untuk geografi untuk pendidikan dasar saja; kelaskan di 372.891."}]'::jsonb,
            '[{"file":"Kelas 370-379.pdf","page":22,"raw_title":"372.89 Pelajaran Sejarah dan Geografi untuk Pendidikan Dasar"}]'::jsonb,
            22,
            'Sejarah dan geografi untuk pendidikan dasar atau sejarah untuk pendidikan dasar saja masuk ke kelas ini.
Ilmu pengetahuan sosial untuk pendidikan dasar, studi sosial untuk pendidikan dasar masuk ke kelas ini.
Jangan digunakan untuk geografi untuk pendidikan dasar saja; kelaskan di 372.891.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '372.218'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '372.218',
            'Taman Kanak-Kanak, TK',
            NULL,
            '372.218 Taman Kanak-Kanak, TK',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '372.21' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Pendidikan"}]'::jsonb,
            '[{"file":"Kelas 370-379.pdf","page":18,"raw_title":"372.218 Taman Kanak-Kanak, TK"}]'::jsonb,
            18,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '372.241'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '372.241',
            'Kelas Kecil, 1 - 3',
            NULL,
            '372.241 Kelas Kecil, 1 - 3',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '372.2' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Pendidikan"},{"type":"note","text":"Sekolah dasar kelas 1 - 3 masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 370-379.pdf","page":18,"raw_title":"372.241 Kelas Kecil, 1 - 3"}]'::jsonb,
            18,
            'Sekolah dasar kelas 1 - 3 masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '372.242'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '372.242',
            'Kelas Besar, 4 - 6',
            NULL,
            '372.242 Kelas Besar, 4 - 6',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '372.2' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Pendidikan"},{"type":"note","text":"Sekolah dasar kelas 4 - 6 masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 370-379.pdf","page":18,"raw_title":"372.242 Kelas Besar, 4 - 6"}]'::jsonb,
            18,
            'Sekolah dasar kelas 4 - 6 masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '372.357'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '372.357',
            'Ilmu Pengetahuan Alam untuk Pendidikan Dasar, Ilmu Pengetahuan Lingkungan untuk Pendidikan Dasar',
            NULL,
            '372.357 Ilmu Pengetahuan Alam untuk Pendidikan Dasar, Ilmu Pengetahuan Lingkungan untuk Pendidikan Dasar',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '372.35' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Pendidikan"},{"type":"note","text":"Studi alam untuk pendidikan dasar, IPA untuk pendidikan dasar, studi lingkungan untuk pendidikan dasar, karya wisata, dharma wisata"},{"type":"note","text":"masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 370-379.pdf","page":19,"raw_title":"372.357 Ilmu Pengetahuan Alam untuk Pendidikan Dasar, Ilmu Pengetahuan Lingkungan untuk Pendidikan Dasar"}]'::jsonb,
            19,
            'Studi alam untuk pendidikan dasar, IPA untuk pendidikan dasar, studi lingkungan untuk pendidikan dasar, karya wisata, dharma wisata
masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '372.358'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '372.358',
            'Teknologi dan Ilmu Terapan untuk Pendidikan Dasar',
            NULL,
            '372.358 Teknologi dan Ilmu Terapan untuk Pendidikan Dasar',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '372.35' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Pendidikan"},{"type":"note","text":"Robot untuk pendidikan dasar, robotik untuk pendidikan dasar masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 370-379.pdf","page":19,"raw_title":"372.358 Teknologi dan Ilmu Terapan untuk Pendidikan Dasar"}]'::jsonb,
            19,
            'Robot untuk pendidikan dasar, robotik untuk pendidikan dasar masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '372.372'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '372.372',
            'Pendidikan Seks untuk Pendidikan Dasar',
            NULL,
            '372.372 Pendidikan Seks untuk Pendidikan Dasar',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '372.37' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Pendidikan"}]'::jsonb,
            '[{"file":"Kelas 370-379.pdf","page":19,"raw_title":"372.372 Pendidikan Seks untuk Pendidikan Dasar"}]'::jsonb,
            19,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '372.623'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '372.623',
            'Kemampuan Menulis untuk Pendidikan Dasar',
            NULL,
            '372.623 Kemampuan Menulis untuk Pendidikan Dasar',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '372.62' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Pendidikan"}]'::jsonb,
            '[{"file":"Kelas 370-379.pdf","page":21,"raw_title":"372.623 Kemampuan Menulis untuk Pendidikan Dasar"}]'::jsonb,
            21,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '372.674'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '372.674',
            'Cerita Boneka sebagai Media Pendidikan',
            NULL,
            '372.674 Cerita Boneka sebagai Media Pendidikan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '372.6' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Pendidikan"}]'::jsonb,
            '[{"file":"Kelas 370-379.pdf","page":21,"raw_title":"372.674 Cerita Boneka sebagai Media Pendidikan"}]'::jsonb,
            21,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '372.677'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '372.677',
            'Bercerita sebagai Media Pendidikan',
            NULL,
            '372.677 Bercerita sebagai Media Pendidikan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '372.6' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Pendidikan"}]'::jsonb,
            '[{"file":"Kelas 370-379.pdf","page":21,"raw_title":"372.677 Bercerita sebagai Media Pendidikan"}]'::jsonb,
            21,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '372.891'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '372.891',
            'Pelajaran Geografi untuk Pendidikan Dasar',
            NULL,
            '372.891 Pelajaran Geografi untuk Pendidikan Dasar',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '372.89' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Pendidikan"}]'::jsonb,
            '[{"file":"Kelas 370-379.pdf","page":22,"raw_title":"372.891 Pelajaran Geografi untuk Pendidikan Dasar"}]'::jsonb,
            22,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '373.19'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '373.19',
            'Kurikulum Pendidikan Lanjutan, Kurikulum Pendidikan Menengah',
            NULL,
            '373.19 Kurikulum Pendidikan Lanjutan, Kurikulum Pendidikan Menengah',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '373.1' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Pendidikan"}]'::jsonb,
            '[{"file":"Kelas 370-379.pdf","page":23,"raw_title":"373.19 Kurikulum Pendidikan Lanjutan, Kurikulum Pendidikan Menengah"}]'::jsonb,
            23,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '373.236'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '373.236',
            'Sekolah Menengah Pertama, SMP',
            NULL,
            '373.236 Sekolah Menengah Pertama, SMP',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '373.23' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Pendidikan"},{"type":"note","text":"Sekolah lanjutan tingkat pertama/SLTP masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 370-379.pdf","page":23,"raw_title":"373.236 Sekolah Menengah Pertama, SMP"}]'::jsonb,
            23,
            'Sekolah lanjutan tingkat pertama/SLTP masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '373.238'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '373.238',
            'Sekolah Menengah Atas, SMA',
            NULL,
            '373.238 Sekolah Menengah Atas, SMA',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '373.23' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Pendidikan"},{"type":"note","text":"Sekolah lanjutan tingkat atas/SLTA, sekolah menengah umum/SMU masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 370-379.pdf","page":23,"raw_title":"373.238 Sekolah Menengah Atas, SMA"}]'::jsonb,
            23,
            'Sekolah lanjutan tingkat atas/SLTA, sekolah menengah umum/SMU masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '374.0124'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '374.0124',
            'Program Pendidikan Literasi untuk Orang Dewasa',
            NULL,
            '374.0124 Program Pendidikan Literasi untuk Orang Dewasa',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '374.012' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Pendidikan"}]'::jsonb,
            '[{"file":"Kelas 370-379.pdf","page":25,"raw_title":"374.0124 Program Pendidikan Literasi untuk Orang Dewasa"}]'::jsonb,
            25,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '374.9598'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '374.9598',
            'Pendidikan untuk Orang Dewasa di Indonesia',
            NULL,
            '374.9598 Pendidikan untuk Orang Dewasa di Indonesia',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '374.9' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Pendidikan"},{"type":"note","text":"Sejarah pendidikan untuk orang dewasa di Indonesia masuk ke kelas ini."},{"type":"note","text":"Tambahkan pada nomor dasar 374.9 notasi dari Tabel 2 Perluasan Wilayah Indonesia untuk lokasi yang lebih rinci."},{"type":"example","text":"Contoh: pendidikan untuk orang dewasa di Kota Medan 374.95981211."},{"type":"note","text":"Kurikulum"}]'::jsonb,
            '[{"file":"Kelas 370-379.pdf","page":25,"raw_title":"374.9598 Pendidikan untuk Orang Dewasa di Indonesia"}]'::jsonb,
            25,
            'Sejarah pendidikan untuk orang dewasa di Indonesia masuk ke kelas ini.
Tambahkan pada nomor dasar 374.9 notasi dari Tabel 2 Perluasan Wilayah Indonesia untuk lokasi yang lebih rinci.
Contoh: pendidikan untuk orang dewasa di Kota Medan 374.95981211.
Kurikulum'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    RAISE NOTICE 'DDC 370–374 (Pendidikan Umum, Karakter, Kurikulum & Dewasa) Selesai: % baru dimasukkan, % dilewati.', v_inserted_count, v_skipped_count;
END $$;
