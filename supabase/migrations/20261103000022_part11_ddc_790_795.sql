-- ====================================================================
-- Maktabah Elektronik — DDC 790–795 (Rekreasi, Pertunjukan, Hiburan & Permainan) (Bagian 11 dari 13)
-- Total Entri: 120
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
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '790'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '790',
            'Rekreasional dan Seni Pertunjukan',
            NULL,
            '790 Rekreasional dan Seni Pertunjukan',
            2,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '700' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Rekreasional dan Seni Pertunjukan"},{"type":"note","text":"Kegiatan yang bersifat rekreatif."},{"type":"note","text":"Karya interdisipliner tentang rekreasi, kebijakan pemerintah tentang rekreasi masuk ke kelas ini."},{"type":"exclusion_note","text":"Jangan digunakan untuk karya komprehensif tentang olahraga; kelaskan di 796 ."},{"type":"exclusion_note","text":"Jangan digunakan untuk seni pertunjukan saja; kelaskan di 790.2 ."},{"type":"exclusion_note","text":"Jangan digunakan untuk pertunjukan umum; kelaskan di 791 ."}]'::jsonb,
            '[{"file":"Kelas 790-799.pdf","page":1,"raw_title":"790 Rekreasional dan Seni Pertunjukan"}]'::jsonb,
            1,
            'Kegiatan yang bersifat rekreatif.
Karya interdisipliner tentang rekreasi, kebijakan pemerintah tentang rekreasi masuk ke kelas ini.
Jangan digunakan untuk karya komprehensif tentang olahraga; kelaskan di 796 .
Jangan digunakan untuk seni pertunjukan saja; kelaskan di 790.2 .
Jangan digunakan untuk pertunjukan umum; kelaskan di 791 .'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '790.01'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '790.01',
            'Filsafat dan Teori Rekreasi, Filsafat dan Teori Seni Pertunjukan',
            NULL,
            '790.01 Filsafat dan Teori Rekreasi, Filsafat dan Teori Seni Pertunjukan',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '790' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Rekreasional dan Seni Pertunjukan"}]'::jsonb,
            '[{"file":"Kelas 790-799.pdf","page":1,"raw_title":"790.01 Filsafat dan Teori Rekreasi, Filsafat dan Teori Seni Pertunjukan"}]'::jsonb,
            1,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '790.1'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '790.1',
            'Aktivitas Rekreasi Pada Umumnya',
            NULL,
            '790.1 Aktivitas Rekreasi Pada Umumnya',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '790' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Rekreasional dan Seni Pertunjukan"},{"type":"note","text":"Kegiatan yang berhubungan dengan rekreasi, waktu senggang dan kegiatan yang bersifat rekreatif."},{"type":"note","text":"Karya komprehensif tentang permainan pada umumnya masuk ke kelas ini."},{"type":"note","text":"Pergi berlibur masuk ke kelas ini."},{"type":"note","text":"Begitu juga piknik, pelesir, melancong."}]'::jsonb,
            '[{"file":"Kelas 790-799.pdf","page":2,"raw_title":"790.1 Aktivitas Rekreasi Pada Umumnya"}]'::jsonb,
            2,
            'Kegiatan yang berhubungan dengan rekreasi, waktu senggang dan kegiatan yang bersifat rekreatif.
Karya komprehensif tentang permainan pada umumnya masuk ke kelas ini.
Pergi berlibur masuk ke kelas ini.
Begitu juga piknik, pelesir, melancong.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '790.01 - 790.09'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '790.01 - 790.09',
            'Subdivisi Standar dari Rekreasi dan Seni Pertunjukan',
            NULL,
            '790.01 - 790.09 Subdivisi Standar dari Rekreasi dan Seni Pertunjukan',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '790' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'number_range',
            'verified',
            'pending',
            TRUE,
            FALSE,
            '[{"type":"group_header","text":"Rekreasional dan Seni Pertunjukan"}]'::jsonb,
            '[{"file":"Kelas 790-799.pdf","page":1,"raw_title":"790.01 - 790.09 Subdivisi Standar dari Rekreasi dan Seni Pertunjukan"}]'::jsonb,
            1,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '790.02'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '790.02',
            'Aneka Ragam tentang Kesenian Umum',
            NULL,
            '790.02 Aneka Ragam tentang Kesenian Umum',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '790' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Rekreasional dan Seni Pertunjukan"}]'::jsonb,
            '[{"file":"Kelas 790-799.pdf","page":1,"raw_title":"790.02 Aneka Ragam tentang Kesenian Umum"}]'::jsonb,
            1,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '790.2'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '790.2',
            'Seni Pertunjukan',
            NULL,
            '790.2 Seni Pertunjukan',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '790' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Rekreasional dan Seni Pertunjukan"},{"type":"note","text":"Pertunjukan Umum"}]'::jsonb,
            '[{"file":"Kelas 790-799.pdf","page":3,"raw_title":"790.2 Seni Pertunjukan"}]'::jsonb,
            3,
            'Pertunjukan Umum'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '790.03'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '790.03',
            'Kamus Kesenian Umum, Ensiklopedia Kesenian Umum, Konkordans Kesenian Umum',
            NULL,
            '790.03 Kamus Kesenian Umum, Ensiklopedia Kesenian Umum, Konkordans Kesenian Umum',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '790' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Rekreasional dan Seni Pertunjukan"},{"type":"note","text":"Kamus karya seni, ensiklopedia karya seni, konkordans karya seni masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 790-799.pdf","page":1,"raw_title":"790.03 Kamus Kesenian Umum, Ensiklopedia Kesenian Umum, Konkordans Kesenian Umum"}]'::jsonb,
            1,
            'Kamus karya seni, ensiklopedia karya seni, konkordans karya seni masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '790.04'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '790.04',
            'Topik-topik Khusus tentang Kesenian Umum',
            NULL,
            '790.04 Topik-topik Khusus tentang Kesenian Umum',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '790' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Rekreasional dan Seni Pertunjukan"}]'::jsonb,
            '[{"file":"Kelas 790-799.pdf","page":1,"raw_title":"790.04 Topik-topik Khusus tentang Kesenian Umum"}]'::jsonb,
            1,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '790.05'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '790.05',
            'Terbitan Berseri Kesenian Umum, Terbitan Berkala Kesenian Umum',
            NULL,
            '790.05 Terbitan Berseri Kesenian Umum, Terbitan Berkala Kesenian Umum',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '790' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Rekreasional dan Seni Pertunjukan"},{"type":"note","text":"Majalah kesenian, jurnal kesenian, buletin kesenian masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 790-799.pdf","page":2,"raw_title":"790.05 Terbitan Berseri Kesenian Umum, Terbitan Berkala Kesenian Umum"}]'::jsonb,
            2,
            'Majalah kesenian, jurnal kesenian, buletin kesenian masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '790.06'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '790.06',
            'Organisasi dan Manajemen Kesenian Umum',
            NULL,
            '790.06 Organisasi dan Manajemen Kesenian Umum',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '790' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Rekreasional dan Seni Pertunjukan"}]'::jsonb,
            '[{"file":"Kelas 790-799.pdf","page":2,"raw_title":"790.06 Organisasi dan Manajemen Kesenian Umum"}]'::jsonb,
            2,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '790.07'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '790.07',
            'Pendidikan Kesenian Umum, Pelatihan Kesenian Umum',
            NULL,
            '790.07 Pendidikan Kesenian Umum, Pelatihan Kesenian Umum',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '790' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Rekreasional dan Seni Pertunjukan"}]'::jsonb,
            '[{"file":"Kelas 790-799.pdf","page":2,"raw_title":"790.07 Pendidikan Kesenian Umum, Pelatihan Kesenian Umum"}]'::jsonb,
            2,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '790.09'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '790.09',
            'Sejarah Kesenian Umum, Lokasi Geografis Tertentu Kesenian Umum',
            NULL,
            '790.09 Sejarah Kesenian Umum, Lokasi Geografis Tertentu Kesenian Umum',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '790' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Rekreasional dan Seni Pertunjukan"},{"type":"note","text":"Tambahkan notasi dari Tabel 2 atau Tabel 2 Perluasan Wilayah Indonesia apabila diperlukan."},{"type":"example","text":"Contoh: kesenian umum di Indonesia 790.09598 , sejarah kesenian umum di Indonesia 790.09598 ."}]'::jsonb,
            '[{"file":"Kelas 790-799.pdf","page":2,"raw_title":"790.09 Sejarah Kesenian Umum, Lokasi Geografis Tertentu Kesenian Umum"}]'::jsonb,
            2,
            'Tambahkan notasi dari Tabel 2 atau Tabel 2 Perluasan Wilayah Indonesia apabila diperlukan.
Contoh: kesenian umum di Indonesia 790.09598 , sejarah kesenian umum di Indonesia 790.09598 .'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '790.042 - 790.049'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '790.042 - 790.049',
            'Kesenian dengan Tema dan Subjek Khusus',
            NULL,
            '790.042 - 790.049 Kesenian dengan Tema dan Subjek Khusus',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '790' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'number_range',
            'verified',
            'pending',
            TRUE,
            FALSE,
            '[{"type":"group_header","text":"Rekreasional dan Seni Pertunjukan"},{"type":"note","text":"Tambahkan pada nomor dasar 790.04 dengan mengikuti angka 3 notasi 32 - 39 dari Tabel 3C."},{"type":"example","text":"Contoh: tema sejarah dalam seni 790.458 (bukan 790.4358)."}]'::jsonb,
            '[{"file":"Kelas 790-799.pdf","page":2,"raw_title":"790.042 - 790.049 Kesenian dengan Tema dan Subjek Khusus"}]'::jsonb,
            2,
            'Tambahkan pada nomor dasar 790.04 dengan mengikuti angka 3 notasi 32 - 39 dari Tabel 3C.
Contoh: tema sejarah dalam seni 790.458 (bukan 790.4358).'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '791'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '791',
            'Pertunjukan Umum, Pertunjukan untuk Khalayak Umum',
            NULL,
            '791 Pertunjukan Umum, Pertunjukan untuk Khalayak Umum',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '790' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Rekreasional dan Seni Pertunjukan"},{"type":"note","text":"Pertunjukan di pekan raya masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 790-799.pdf","page":3,"raw_title":"791 Pertunjukan Umum, Pertunjukan untuk Khalayak Umum"}]'::jsonb,
            3,
            'Pertunjukan di pekan raya masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '792'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '792',
            'Seni Pertunjukan Panggung, Teater',
            NULL,
            '792 Seni Pertunjukan Panggung, Teater',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '790' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Rekreasional dan Seni Pertunjukan"},{"type":"note","text":"Karya komprehensif tentang teater, drama, dan sandiwara masuk ke kelas ini."},{"type":"exclusion_note","text":"Jangan digunakan untuk drama dan sandiwara berbahasa Indonesia; kelaskan di 899.2212 atau nomor opsional 812 ."},{"type":"exclusion_note","text":"Jangan digunakan untuk drama dan sandiwara dalam kesusastraan Inggris; kelaskan di 822 , dan lain-lain sesuai dengan bahasa"},{"type":"note","text":"kesusastraan masing-masing."}]'::jsonb,
            '[{"file":"Kelas 790-799.pdf","page":7,"raw_title":"792 Seni Pertunjukan Panggung, Teater"}]'::jsonb,
            7,
            'Karya komprehensif tentang teater, drama, dan sandiwara masuk ke kelas ini.
Jangan digunakan untuk drama dan sandiwara berbahasa Indonesia; kelaskan di 899.2212 atau nomor opsional 812 .
Jangan digunakan untuk drama dan sandiwara dalam kesusastraan Inggris; kelaskan di 822 , dan lain-lain sesuai dengan bahasa
kesusastraan masing-masing.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '793'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '793',
            'Permainan dalam Ruangan, Hiburan dalam Ruangan',
            NULL,
            '793 Permainan dalam Ruangan, Hiburan dalam Ruangan',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '790' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Rekreasional dan Seni Pertunjukan"}]'::jsonb,
            '[{"file":"Kelas 790-799.pdf","page":10,"raw_title":"793 Permainan dalam Ruangan, Hiburan dalam Ruangan"}]'::jsonb,
            10,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '794'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '794',
            'Permainan Ketangkasan Dalam Ruangan',
            NULL,
            '794 Permainan Ketangkasan Dalam Ruangan',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '790' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Rekreasional dan Seni Pertunjukan"},{"type":"note","text":"Karya komprehensif tentang bermain dengan papan permainan masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 790-799.pdf","page":12,"raw_title":"794 Permainan Ketangkasan Dalam Ruangan"}]'::jsonb,
            12,
            'Karya komprehensif tentang bermain dengan papan permainan masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '795'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '795',
            'Permainan Untung-untungan',
            NULL,
            '795 Permainan Untung-untungan',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '790' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Rekreasional dan Seni Pertunjukan"},{"type":"note","text":"Judi, sistem bertaruh dan pertaruhan masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 790-799.pdf","page":13,"raw_title":"795 Permainan Untung-untungan"}]'::jsonb,
            13,
            'Judi, sistem bertaruh dan pertaruhan masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '790.13'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '790.13',
            'Hobi, Kegemaran',
            NULL,
            '790.13 Hobi, Kegemaran',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '790.1' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Rekreasional dan Seni Pertunjukan"},{"type":"note","text":"Karya interdisipliner tentang aneka ragam hobi masuk ke kelas ini."},{"type":"exclusion_note","text":"Jangan digunakan untuk hobi fotografi; kelaskan di 770.2 ."}]'::jsonb,
            '[{"file":"Kelas 790-799.pdf","page":3,"raw_title":"790.13 Hobi, Kegemaran"}]'::jsonb,
            3,
            'Karya interdisipliner tentang aneka ragam hobi masuk ke kelas ini.
Jangan digunakan untuk hobi fotografi; kelaskan di 770.2 .'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '790.19'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '790.19',
            'Aktivitas dan Program Rekreasi untuk Kelompok Orang Tertentu',
            NULL,
            '790.19 Aktivitas dan Program Rekreasi untuk Kelompok Orang Tertentu',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '790.1' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Rekreasional dan Seni Pertunjukan"},{"type":"note","text":"Aktivitas dan program rekreasi untuk anak-anak dan remaja, aktivitas dan program rekreasi untuk orang dewasa, aktivitas dan program"},{"type":"note","text":"rekreasi untuk orang sakit, aktivitas dan program rekreasi untuk disabilitas/aktivitas dan program rekreasi untuk difabel/aktivitas dan"},{"type":"note","text":"program rekreasi untuk penyandang cacat masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 790-799.pdf","page":3,"raw_title":"790.19 Aktivitas dan Program Rekreasi untuk Kelompok Orang Tertentu"}]'::jsonb,
            3,
            'Aktivitas dan program rekreasi untuk anak-anak dan remaja, aktivitas dan program rekreasi untuk orang dewasa, aktivitas dan program
rekreasi untuk orang sakit, aktivitas dan program rekreasi untuk disabilitas/aktivitas dan program rekreasi untuk difabel/aktivitas dan
program rekreasi untuk penyandang cacat masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '790.025'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '790.025',
            'Direktori Kesenian Umum',
            NULL,
            '790.025 Direktori Kesenian Umum',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '790.02' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Rekreasional dan Seni Pertunjukan"}]'::jsonb,
            '[{"file":"Kelas 790-799.pdf","page":1,"raw_title":"790.025 Direktori Kesenian Umum"}]'::jsonb,
            1,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '790.041'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '790.041',
            'Kesenian yang Menampilkan Gaya, Suasana, dan Aliran',
            NULL,
            '790.041 Kesenian yang Menampilkan Gaya, Suasana, dan Aliran',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '790.04' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Rekreasional dan Seni Pertunjukan"},{"type":"note","text":"Tambahkan pada nomor 790.041 dengan mengikuti angka 1 notasi 11 - 18 dari Tabel 3C."},{"type":"example","text":"Contoh: horor dalam seni 790.04164 (bukan 790.41164)."}]'::jsonb,
            '[{"file":"Kelas 790-799.pdf","page":1,"raw_title":"790.041 Kesenian yang Menampilkan Gaya, Suasana, dan Aliran"}]'::jsonb,
            1,
            'Tambahkan pada nomor 790.041 dengan mengikuti angka 1 notasi 11 - 18 dari Tabel 3C.
Contoh: horor dalam seni 790.04164 (bukan 790.41164).'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '790.072'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '790.072',
            'Riset Penelitian Kesenian Umum',
            NULL,
            '790.072 Riset Penelitian Kesenian Umum',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '790.07' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Rekreasional dan Seni Pertunjukan"},{"type":"note","text":"Eksperimen kesenian masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 790-799.pdf","page":2,"raw_title":"790.072 Riset Penelitian Kesenian Umum"}]'::jsonb,
            2,
            'Eksperimen kesenian masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '790.092'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '790.092',
            'Seniman, Ahli Kesenian',
            NULL,
            '790.092 Seniman, Ahli Kesenian',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '790.09' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Rekreasional dan Seni Pertunjukan"},{"type":"note","text":"Nomor opsional: 927 biografi seniman, biografi ahli kesenian."},{"type":"note","text":"Aktivitas Rekreasi Pada Umumnya"}]'::jsonb,
            '[{"file":"Kelas 790-799.pdf","page":2,"raw_title":"790.092 Seniman, Ahli Kesenian"}]'::jsonb,
            2,
            'Nomor opsional: 927 biografi seniman, biografi ahli kesenian.
Aktivitas Rekreasi Pada Umumnya'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '791.01'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '791.01',
            'Filsafat dan Teori Pertunjukan Umum',
            NULL,
            '791.01 Filsafat dan Teori Pertunjukan Umum',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '791' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Rekreasional dan Seni Pertunjukan"}]'::jsonb,
            '[{"file":"Kelas 790-799.pdf","page":3,"raw_title":"791.01 Filsafat dan Teori Pertunjukan Umum"}]'::jsonb,
            3,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '791.1'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '791.1',
            'Pertunjukan Keliling',
            NULL,
            '791.1 Pertunjukan Keliling',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '791' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Rekreasional dan Seni Pertunjukan"},{"type":"note","text":"Penjual obat keliling, topeng monyet, kuda lumping, pengamen keliling masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 790-799.pdf","page":4,"raw_title":"791.1 Pertunjukan Keliling"},{"file":"Kelas 790-799.pdf","page":8,"raw_title":"791.1 Drama Serius"}]'::jsonb,
            4,
            'Penjual obat keliling, topeng monyet, kuda lumping, pengamen keliling masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '791.01 - 791.09'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '791.01 - 791.09',
            'Subdivisi Standar dari Pertunjukan Umum',
            NULL,
            '791.01 - 791.09 Subdivisi Standar dari Pertunjukan Umum',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '791' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'number_range',
            'verified',
            'pending',
            TRUE,
            FALSE,
            '[{"type":"group_header","text":"Rekreasional dan Seni Pertunjukan"}]'::jsonb,
            '[{"file":"Kelas 790-799.pdf","page":3,"raw_title":"791.01 - 791.09 Subdivisi Standar dari Pertunjukan Umum"}]'::jsonb,
            3,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '791.3'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '791.3',
            'Sirkus',
            NULL,
            '791.3 Sirkus',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '791' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Rekreasional dan Seni Pertunjukan"},{"type":"note","text":"Sirkus akrobat, sirkus trapeze, pertunjukan hewan terlatih, pertunjukan badut sirkus masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 790-799.pdf","page":4,"raw_title":"791.3 Sirkus"}]'::jsonb,
            4,
            'Sirkus akrobat, sirkus trapeze, pertunjukan hewan terlatih, pertunjukan badut sirkus masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '791.6'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '791.6',
            'Pertunjukan Parade',
            NULL,
            '791.6 Pertunjukan Parade',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '791' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Rekreasional dan Seni Pertunjukan"},{"type":"note","text":"Pawai, arak-arakan masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 790-799.pdf","page":6,"raw_title":"791.6 Pertunjukan Parade"}]'::jsonb,
            6,
            'Pawai, arak-arakan masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '791.8'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '791.8',
            'Pertunjukan Hewan',
            NULL,
            '791.8 Pertunjukan Hewan',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '791' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Rekreasional dan Seni Pertunjukan"},{"type":"note","text":"Sabung ayam masuk ke kelas ini."},{"type":"exclusion_note","text":"Jangan digunakan untuk olahraga balapan hewan; kelaskan di 798 ."}]'::jsonb,
            '[{"file":"Kelas 790-799.pdf","page":6,"raw_title":"791.8 Pertunjukan Hewan"}]'::jsonb,
            6,
            'Sabung ayam masuk ke kelas ini.
Jangan digunakan untuk olahraga balapan hewan; kelaskan di 798 .'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '791.09'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '791.09',
            'Sejarah Pertunjukan Umum, Lokasi Geografis Tertentu Pertunjukan Umum',
            NULL,
            '791.09 Sejarah Pertunjukan Umum, Lokasi Geografis Tertentu Pertunjukan Umum',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '791' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Rekreasional dan Seni Pertunjukan"},{"type":"note","text":"Tambahkan notasi dari Tabel 2 atau Tabel 2 Perluasan Wilayah Indonesia apabila diperlukan."},{"type":"example","text":"Contoh: pertunjukan umum di Indonesia 791.09598 , sejarah pertunjukan umum di Indonesia 791.09598 ."}]'::jsonb,
            '[{"file":"Kelas 790-799.pdf","page":4,"raw_title":"791.09 Sejarah Pertunjukan Umum, Lokasi Geografis Tertentu Pertunjukan Umum"}]'::jsonb,
            4,
            'Tambahkan notasi dari Tabel 2 atau Tabel 2 Perluasan Wilayah Indonesia apabila diperlukan.
Contoh: pertunjukan umum di Indonesia 791.09598 , sejarah pertunjukan umum di Indonesia 791.09598 .'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '791.43'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '791.43',
            'Gambar Bergerak, Bioskop, Movie, Film Hiburan, Sinema',
            NULL,
            '791.43 Gambar Bergerak, Bioskop, Movie, Film Hiburan, Sinema',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '791' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Rekreasional dan Seni Pertunjukan"},{"type":"note","text":"Film tiga dimensi masuk ke kelas ini."},{"type":"note","text":"Begitu juga berita tentang film."},{"type":"exclusion_note","text":"Jangan digunakan untuk film dengan penampilan tertentu; kelaskan di 791.4361 ."},{"type":"exclusion_note","text":"Jangan digunakan untuk film dengan tema tertentu; kelaskan di 791.4362 - 791.4369 ."},{"type":"exclusion_note","text":"Jangan digunakan untuk karya komprehensif tentang drama; kelaskan di 792 ."}]'::jsonb,
            '[{"file":"Kelas 790-799.pdf","page":4,"raw_title":"791.43 Gambar Bergerak, Bioskop, Movie, Film Hiburan, Sinema"}]'::jsonb,
            4,
            'Film tiga dimensi masuk ke kelas ini.
Begitu juga berita tentang film.
Jangan digunakan untuk film dengan penampilan tertentu; kelaskan di 791.4361 .
Jangan digunakan untuk film dengan tema tertentu; kelaskan di 791.4362 - 791.4369 .
Jangan digunakan untuk karya komprehensif tentang drama; kelaskan di 792 .'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '791.44'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '791.44',
            'Pertunjukan di Radio',
            NULL,
            '791.44 Pertunjukan di Radio',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '791' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Rekreasional dan Seni Pertunjukan"}]'::jsonb,
            '[{"file":"Kelas 790-799.pdf","page":6,"raw_title":"791.44 Pertunjukan di Radio"}]'::jsonb,
            6,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '791.45'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '791.45',
            'Pertunjukan di Televisi',
            NULL,
            '791.45 Pertunjukan di Televisi',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '791' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Rekreasional dan Seni Pertunjukan"},{"type":"note","text":"Sinetron masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 790-799.pdf","page":6,"raw_title":"791.45 Pertunjukan di Televisi"}]'::jsonb,
            6,
            'Sinetron masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '791.53'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '791.53',
            'Pertunjukan Wayang Kulit, Marionette',
            NULL,
            '791.53 Pertunjukan Wayang Kulit, Marionette',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '791' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Rekreasional dan Seni Pertunjukan"},{"type":"note","text":"Karya komprehensif tentang wayang kulit dan perdalangan wayang masuk ke kelas ini."},{"type":"note","text":"Begitu juga dalang wayang kulit."}]'::jsonb,
            '[{"file":"Kelas 790-799.pdf","page":6,"raw_title":"791.53 Pertunjukan Wayang Kulit, Marionette"}]'::jsonb,
            6,
            'Karya komprehensif tentang wayang kulit dan perdalangan wayang masuk ke kelas ini.
Begitu juga dalang wayang kulit.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '791.069'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '791.069',
            'Manajemen Pertunjukan Umum',
            NULL,
            '791.069 Manajemen Pertunjukan Umum',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '791' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Rekreasional dan Seni Pertunjukan"}]'::jsonb,
            '[{"file":"Kelas 790-799.pdf","page":4,"raw_title":"791.069 Manajemen Pertunjukan Umum"}]'::jsonb,
            4,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '791.4362 - 791.4369'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '791.4362 - 791.4369',
            'Film dengan Tema dan Subjek Tertentu',
            NULL,
            '791.4362 - 791.4369 Film dengan Tema dan Subjek Tertentu',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '791' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'number_range',
            'verified',
            'pending',
            TRUE,
            FALSE,
            '[{"type":"group_header","text":"Rekreasional dan Seni Pertunjukan"},{"type":"note","text":"Tambahkan pada nomor dasar 791.436 dengan mengikuti angka 3 notasi 32 - 39 dari Tabel 3C."},{"type":"example","text":"Contoh: film western/film koboi 791.4365878 (bukan 791.43635878)."}]'::jsonb,
            '[{"file":"Kelas 790-799.pdf","page":5,"raw_title":"791.4362 - 791.4369 Film dengan Tema dan Subjek Tertentu"}]'::jsonb,
            5,
            'Tambahkan pada nomor dasar 791.436 dengan mengikuti angka 3 notasi 32 - 39 dari Tabel 3C.
Contoh: film western/film koboi 791.4365878 (bukan 791.43635878).'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '792.01'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '792.01',
            'Filsafat dan Teori Teater',
            NULL,
            '792.01 Filsafat dan Teori Teater',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '792' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Rekreasional dan Seni Pertunjukan"}]'::jsonb,
            '[{"file":"Kelas 790-799.pdf","page":7,"raw_title":"792.01 Filsafat dan Teori Teater"}]'::jsonb,
            7,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '792.01 - 792.09'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '792.01 - 792.09',
            'Subdivisi Standar dari Theater',
            NULL,
            '792.01 - 792.09 Subdivisi Standar dari Theater',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '792' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'number_range',
            'verified',
            'pending',
            TRUE,
            FALSE,
            '[{"type":"group_header","text":"Rekreasional dan Seni Pertunjukan"}]'::jsonb,
            '[{"file":"Kelas 790-799.pdf","page":7,"raw_title":"792.01 - 792.09 Subdivisi Standar dari Theater"}]'::jsonb,
            7,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '792.02'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '792.02',
            'Teknik Teater, Prosedur Teater',
            NULL,
            '792.02 Teknik Teater, Prosedur Teater',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '792' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Rekreasional dan Seni Pertunjukan"},{"type":"note","text":"Teater jalanan, teater mini, produksi teater, penyutradaraan teater masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 790-799.pdf","page":7,"raw_title":"792.02 Teknik Teater, Prosedur Teater"}]'::jsonb,
            7,
            'Teater jalanan, teater mini, produksi teater, penyutradaraan teater masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '792.3'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '792.3',
            'Pantomim',
            NULL,
            '792.3 Pantomim',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '792' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Rekreasional dan Seni Pertunjukan"},{"type":"note","text":"Pantomim: pertunjukan sandiwara bisu dengan gerak tubuh."},{"type":"note","text":"Mimik, panto masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 790-799.pdf","page":8,"raw_title":"792.3 Pantomim"}]'::jsonb,
            8,
            'Pantomim: pertunjukan sandiwara bisu dengan gerak tubuh.
Mimik, panto masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '792.5'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '792.5',
            'Drama Opera',
            NULL,
            '792.5 Drama Opera',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '792' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Rekreasional dan Seni Pertunjukan"}]'::jsonb,
            '[{"file":"Kelas 790-799.pdf","page":9,"raw_title":"792.5 Drama Opera"}]'::jsonb,
            9,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '792.6'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '792.6',
            'Opera Musikal',
            NULL,
            '792.6 Opera Musikal',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '792' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Rekreasional dan Seni Pertunjukan"}]'::jsonb,
            '[{"file":"Kelas 790-799.pdf","page":9,"raw_title":"792.6 Opera Musikal"}]'::jsonb,
            9,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '792.7'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '792.7',
            'Aneka Ragam Pertunjukan',
            NULL,
            '792.7 Aneka Ragam Pertunjukan',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '792' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Rekreasional dan Seni Pertunjukan"},{"type":"note","text":"Burlesque, kabaret, vaudeville masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 790-799.pdf","page":9,"raw_title":"792.7 Aneka Ragam Pertunjukan"}]'::jsonb,
            9,
            'Burlesque, kabaret, vaudeville masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '792.8'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '792.8',
            'Balet dan Tarian Modern',
            NULL,
            '792.8 Balet dan Tarian Modern',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '792' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Rekreasional dan Seni Pertunjukan"},{"type":"note","text":"Karya komprehensif tentang tari, menari, dansa, berdansa, dan tari-tarian masuk ke kelas ini."},{"type":"note","text":"Begitu juga tari kejang."}]'::jsonb,
            '[{"file":"Kelas 790-799.pdf","page":9,"raw_title":"792.8 Balet dan Tarian Modern"}]'::jsonb,
            9,
            'Karya komprehensif tentang tari, menari, dansa, berdansa, dan tari-tarian masuk ke kelas ini.
Begitu juga tari kejang.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '792.09'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '792.09',
            'Sejarah Teater, Lokasi Geografis Tertentu Teater',
            NULL,
            '792.09 Sejarah Teater, Lokasi Geografis Tertentu Teater',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '792' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Rekreasional dan Seni Pertunjukan"},{"type":"note","text":"Tambahkan notasi dari Tabel 2 atau Tabel 2 Perluasan Wilayah Indonesia apabila diperlukan."},{"type":"example","text":"Contoh: teater di Indonesia 792.09598 , sejarah teater di Indonesia 792.09598 ."},{"type":"note","text":"Seni Pertunjukan Tertentu"}]'::jsonb,
            '[{"file":"Kelas 790-799.pdf","page":8,"raw_title":"792.09 Sejarah Teater, Lokasi Geografis Tertentu Teater"}]'::jsonb,
            8,
            'Tambahkan notasi dari Tabel 2 atau Tabel 2 Perluasan Wilayah Indonesia apabila diperlukan.
Contoh: teater di Indonesia 792.09598 , sejarah teater di Indonesia 792.09598 .
Seni Pertunjukan Tertentu'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '792.9'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '792.9',
            'Produksi Seni Pertunjukan Panggung',
            NULL,
            '792.9 Produksi Seni Pertunjukan Panggung',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '792' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Rekreasional dan Seni Pertunjukan"},{"type":"note","text":"Kritik dan apresiasi seni pertunjukan panggung masuk ke kelas ini."},{"type":"note","text":"Permainan dalam Ruangan"}]'::jsonb,
            '[{"file":"Kelas 790-799.pdf","page":10,"raw_title":"792.9 Produksi Seni Pertunjukan Panggung"}]'::jsonb,
            10,
            'Kritik dan apresiasi seni pertunjukan panggung masuk ke kelas ini.
Permainan dalam Ruangan'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '792.12'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '792.12',
            'Drama Tragedi',
            NULL,
            '792.12 Drama Tragedi',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '792' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Rekreasional dan Seni Pertunjukan"}]'::jsonb,
            '[{"file":"Kelas 790-799.pdf","page":8,"raw_title":"792.12 Drama Tragedi"}]'::jsonb,
            8,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '792.14'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '792.14',
            'Drama Historis',
            NULL,
            '792.14 Drama Historis',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '792' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Rekreasional dan Seni Pertunjukan"},{"type":"note","text":"Ludruk, lenong, ketoprak, wayang orang masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 790-799.pdf","page":8,"raw_title":"792.14 Drama Historis"}]'::jsonb,
            8,
            'Ludruk, lenong, ketoprak, wayang orang masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '792.16'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '792.16',
            'Drama Religi',
            NULL,
            '792.16 Drama Religi',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '792' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Rekreasional dan Seni Pertunjukan"}]'::jsonb,
            '[{"file":"Kelas 790-799.pdf","page":8,"raw_title":"792.16 Drama Religi"}]'::jsonb,
            8,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '792.23'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '792.23',
            'Komedi',
            NULL,
            '792.23 Komedi',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '792' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Rekreasional dan Seni Pertunjukan"},{"type":"note","text":"Lawak, dagelan masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 790-799.pdf","page":8,"raw_title":"792.23 Komedi"}]'::jsonb,
            8,
            'Lawak, dagelan masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '792.27'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '792.27',
            'Melodrama',
            NULL,
            '792.27 Melodrama',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '792' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Rekreasional dan Seni Pertunjukan"},{"type":"note","text":"Drama pembunuhan, drama misteri masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 790-799.pdf","page":8,"raw_title":"792.27 Melodrama"}]'::jsonb,
            8,
            'Drama pembunuhan, drama misteri masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '792.069'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '792.069',
            'Manajemen Teater',
            NULL,
            '792.069 Manajemen Teater',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '792' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Rekreasional dan Seni Pertunjukan"}]'::jsonb,
            '[{"file":"Kelas 790-799.pdf","page":8,"raw_title":"792.069 Manajemen Teater"}]'::jsonb,
            8,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '793.2'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '793.2',
            'Pesta dan Hiburan',
            NULL,
            '793.2 Pesta dan Hiburan',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '793' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Rekreasional dan Seni Pertunjukan"},{"type":"note","text":"Pesta anak-anak, pesta ulang tahun masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 790-799.pdf","page":10,"raw_title":"793.2 Pesta dan Hiburan"}]'::jsonb,
            10,
            'Pesta anak-anak, pesta ulang tahun masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '793.4'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '793.4',
            'Permainan dengan Gerakan',
            NULL,
            '793.4 Permainan dengan Gerakan',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '793' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Rekreasional dan Seni Pertunjukan"},{"type":"note","text":"Kelereng, congklak, dakon, gobak sodor masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 790-799.pdf","page":11,"raw_title":"793.4 Permainan dengan Gerakan"}]'::jsonb,
            11,
            'Kelereng, congklak, dakon, gobak sodor masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '793.7'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '793.7',
            'Permainan yang Tidak Dibatasi Gerakan',
            NULL,
            '793.7 Permainan yang Tidak Dibatasi Gerakan',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '793' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Rekreasional dan Seni Pertunjukan"}]'::jsonb,
            '[{"file":"Kelas 790-799.pdf","page":11,"raw_title":"793.7 Permainan yang Tidak Dibatasi Gerakan"}]'::jsonb,
            11,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '793.8'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '793.8',
            'Permainan Sulap, Sulapan, dan Aktivitas yang Berkaitan',
            NULL,
            '793.8 Permainan Sulap, Sulapan, dan Aktivitas yang Berkaitan',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '793' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Rekreasional dan Seni Pertunjukan"},{"type":"note","text":"Menyulap masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 790-799.pdf","page":11,"raw_title":"793.8 Permainan Sulap, Sulapan, dan Aktivitas yang Berkaitan"}]'::jsonb,
            11,
            'Menyulap masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '793.9'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '793.9',
            'Hiburan dalam Ruangan Lainnya',
            NULL,
            '793.9 Hiburan dalam Ruangan Lainnya',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '793' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Rekreasional dan Seni Pertunjukan"}]'::jsonb,
            '[{"file":"Kelas 790-799.pdf","page":12,"raw_title":"793.9 Hiburan dalam Ruangan Lainnya"}]'::jsonb,
            12,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '793.31'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '793.31',
            'Tari-tarian Daerah, Tari-tarian Nasional',
            NULL,
            '793.31 Tari-tarian Daerah, Tari-tarian Nasional',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '793' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Rekreasional dan Seni Pertunjukan"},{"type":"note","text":"Tarian rakyat masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 790-799.pdf","page":10,"raw_title":"793.31 Tari-tarian Daerah, Tari-tarian Nasional"}]'::jsonb,
            10,
            'Tarian rakyat masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '793.31901 - 793.3105'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '793.31901 - 793.3105',
            'Periode Sejarah dalam Tarian Daerah',
            NULL,
            '793.31901 - 793.3105 Periode Sejarah dalam Tarian Daerah',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '793' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'number_range',
            'verified',
            'pending',
            TRUE,
            FALSE,
            '[{"type":"group_header","text":"Rekreasional dan Seni Pertunjukan"},{"type":"note","text":"Tambahkah pada nomor dasar 793.3190 dengan mengikuti angka 090 notasi 0901 - 0905 dari Tabel 1 ."},{"type":"example","text":"Contoh: tarian daerah pada abad 20 793.31904 (bukan 793.310904)."}]'::jsonb,
            '[{"file":"Kelas 790-799.pdf","page":10,"raw_title":"793.31901 - 793.3105 Periode Sejarah dalam Tarian Daerah"}]'::jsonb,
            10,
            'Tambahkah pada nomor dasar 793.3190 dengan mengikuti angka 090 notasi 0901 - 0905 dari Tabel 1 .
Contoh: tarian daerah pada abad 20 793.31904 (bukan 793.310904).'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '794.1'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '794.1',
            'Catur',
            NULL,
            '794.1 Catur',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '794' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Rekreasional dan Seni Pertunjukan"}]'::jsonb,
            '[{"file":"Kelas 790-799.pdf","page":12,"raw_title":"794.1 Catur"}]'::jsonb,
            12,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '794.2'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '794.2',
            'Dam-daman',
            NULL,
            '794.2 Dam-daman',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '794' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Rekreasional dan Seni Pertunjukan"}]'::jsonb,
            '[{"file":"Kelas 790-799.pdf","page":12,"raw_title":"794.2 Dam-daman"}]'::jsonb,
            12,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '794.3'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '794.3',
            'Lempar Anak Panah',
            NULL,
            '794.3 Lempar Anak Panah',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '794' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Rekreasional dan Seni Pertunjukan"}]'::jsonb,
            '[{"file":"Kelas 790-799.pdf","page":12,"raw_title":"794.3 Lempar Anak Panah"}]'::jsonb,
            12,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '794.6'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '794.6',
            'Bowling',
            NULL,
            '794.6 Bowling',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '794' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Rekreasional dan Seni Pertunjukan"}]'::jsonb,
            '[{"file":"Kelas 790-799.pdf","page":12,"raw_title":"794.6 Bowling"}]'::jsonb,
            12,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '794.8'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '794.8',
            'Permainan Elektronik',
            NULL,
            '794.8 Permainan Elektronik',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '794' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Rekreasional dan Seni Pertunjukan"},{"type":"note","text":"Permainan video game, gamewatch, play station, Xbox masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 790-799.pdf","page":13,"raw_title":"794.8 Permainan Elektronik"}]'::jsonb,
            13,
            'Permainan video game, gamewatch, play station, Xbox masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '794.72'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '794.72',
            'Billiard, Bola Sodok',
            NULL,
            '794.72 Billiard, Bola Sodok',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '794' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Rekreasional dan Seni Pertunjukan"}]'::jsonb,
            '[{"file":"Kelas 790-799.pdf","page":12,"raw_title":"794.72 Billiard, Bola Sodok"}]'::jsonb,
            12,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '794.75'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '794.75',
            'Pinball',
            NULL,
            '794.75 Pinball',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '794' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Rekreasional dan Seni Pertunjukan"}]'::jsonb,
            '[{"file":"Kelas 790-799.pdf","page":13,"raw_title":"794.75 Pinball"}]'::jsonb,
            13,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '794.733'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '794.733',
            'Pool',
            NULL,
            '794.733 Pool',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '794' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Rekreasional dan Seni Pertunjukan"}]'::jsonb,
            '[{"file":"Kelas 790-799.pdf","page":12,"raw_title":"794.733 Pool"}]'::jsonb,
            12,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '794.735'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '794.735',
            'Snooker',
            NULL,
            '794.735 Snooker',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '794' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Rekreasional dan Seni Pertunjukan"}]'::jsonb,
            '[{"file":"Kelas 790-799.pdf","page":13,"raw_title":"794.735 Snooker"}]'::jsonb,
            13,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '795.1'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '795.1',
            'Permainan dengan Dadu',
            NULL,
            '795.1 Permainan dengan Dadu',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '795' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Rekreasional dan Seni Pertunjukan"},{"type":"note","text":"Backgammon, permainan ular tangga, permainan monopoli masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 790-799.pdf","page":13,"raw_title":"795.1 Permainan dengan Dadu"}]'::jsonb,
            13,
            'Backgammon, permainan ular tangga, permainan monopoli masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '795.3'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '795.3',
            'Permainan dengan Angka-angka',
            NULL,
            '795.3 Permainan dengan Angka-angka',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '795' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Rekreasional dan Seni Pertunjukan"},{"type":"note","text":"Bingo, domino, mahjong, lotere, lotto, sudoku masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 790-799.pdf","page":13,"raw_title":"795.3 Permainan dengan Angka-angka"}]'::jsonb,
            13,
            'Bingo, domino, mahjong, lotere, lotto, sudoku masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '795.4'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '795.4',
            'Permainan Kartu',
            NULL,
            '795.4 Permainan Kartu',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '795' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Rekreasional dan Seni Pertunjukan"},{"type":"note","text":"Cribbage, poker, bridge, truf, remi, canasta, baccarat, faro, blackjack, heart, pinochle, solitaire masuk ke kelas ini."},{"type":"note","text":"Atletik dan Olahraga Luar Ruangan"}]'::jsonb,
            '[{"file":"Kelas 790-799.pdf","page":13,"raw_title":"795.4 Permainan Kartu"}]'::jsonb,
            13,
            'Cribbage, poker, bridge, truf, remi, canasta, baccarat, faro, blackjack, heart, pinochle, solitaire masuk ke kelas ini.
Atletik dan Olahraga Luar Ruangan'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '795.23'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '795.23',
            'Rolet, Rollet',
            NULL,
            '795.23 Rolet, Rollet',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '795' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Rekreasional dan Seni Pertunjukan"}]'::jsonb,
            '[{"file":"Kelas 790-799.pdf","page":13,"raw_title":"795.23 Rolet, Rollet"}]'::jsonb,
            13,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '795.27'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '795.27',
            'Permainan Mesin Slot',
            NULL,
            '795.27 Permainan Mesin Slot',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '795' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Rekreasional dan Seni Pertunjukan"}]'::jsonb,
            '[{"file":"Kelas 790-799.pdf","page":13,"raw_title":"795.27 Permainan Mesin Slot"}]'::jsonb,
            13,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '790.132'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '790.132',
            'Hobi Mengoleksi Benda Tertentu',
            NULL,
            '790.132 Hobi Mengoleksi Benda Tertentu',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '790.13' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Rekreasional dan Seni Pertunjukan"},{"type":"exclusion_note","text":"Jangan digunakan untuk mengoleksi perangko; kelaskan di 769.56 ."}]'::jsonb,
            '[{"file":"Kelas 790-799.pdf","page":3,"raw_title":"790.132 Hobi Mengoleksi Benda Tertentu"}]'::jsonb,
            3,
            'Jangan digunakan untuk mengoleksi perangko; kelaskan di 769.56 .'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '790.133'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '790.133',
            'Mainan',
            NULL,
            '790.133 Mainan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '790.13' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Rekreasional dan Seni Pertunjukan"},{"type":"note","text":"Karya komprehensif tentang mainan masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 790-799.pdf","page":3,"raw_title":"790.133 Mainan"}]'::jsonb,
            3,
            'Karya komprehensif tentang mainan masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '791.33'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '791.33',
            'Disko',
            NULL,
            '791.33 Disko',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '791.3' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Rekreasional dan Seni Pertunjukan"}]'::jsonb,
            '[{"file":"Kelas 790-799.pdf","page":11,"raw_title":"791.33 Disko"}]'::jsonb,
            11,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '791.64'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '791.64',
            'Pemandu Sorak',
            NULL,
            '791.64 Pemandu Sorak',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '791.6' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Rekreasional dan Seni Pertunjukan"}]'::jsonb,
            '[{"file":"Kelas 790-799.pdf","page":6,"raw_title":"791.64 Pemandu Sorak"}]'::jsonb,
            6,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '791.66'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '791.66',
            'Kontes Kecantikan',
            NULL,
            '791.66 Kontes Kecantikan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '791.6' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Rekreasional dan Seni Pertunjukan"},{"type":"note","text":"Miss universe, miss world masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 790-799.pdf","page":6,"raw_title":"791.66 Kontes Kecantikan"}]'::jsonb,
            6,
            'Miss universe, miss world masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '791.82'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '791.82',
            'Adu Banteng',
            NULL,
            '791.82 Adu Banteng',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '791.8' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Rekreasional dan Seni Pertunjukan"},{"type":"note","text":"Matador masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 790-799.pdf","page":7,"raw_title":"791.82 Adu Banteng"}]'::jsonb,
            7,
            'Matador masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '791.84'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '791.84',
            'Rodeo',
            NULL,
            '791.84 Rodeo',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '791.8' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Rekreasional dan Seni Pertunjukan"},{"type":"note","text":"Seni Pertunjukan Panggung"}]'::jsonb,
            '[{"file":"Kelas 790-799.pdf","page":7,"raw_title":"791.84 Rodeo"}]'::jsonb,
            7,
            'Seni Pertunjukan Panggung'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '791.092'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '791.092',
            'Penghibur',
            NULL,
            '791.092 Penghibur',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '791.09' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Rekreasional dan Seni Pertunjukan"},{"type":"note","text":"Pemandu acara, pengisi acara masuk ke kelas ini."},{"type":"note","text":"Begitu juga mc/master of ceremony/pemandu acara/pembawa acara/pranatacara."},{"type":"note","text":"Macam-macam Pertunjukan Umum"}]'::jsonb,
            '[{"file":"Kelas 790-799.pdf","page":4,"raw_title":"791.092 Penghibur"}]'::jsonb,
            4,
            'Pemandu acara, pengisi acara masuk ke kelas ini.
Begitu juga mc/master of ceremony/pemandu acara/pembawa acara/pranatacara.
Macam-macam Pertunjukan Umum'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '791.433'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '791.433',
            'Film Amatir',
            NULL,
            '791.433 Film Amatir',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '791.43' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Rekreasional dan Seni Pertunjukan"},{"type":"note","text":"Film indie masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 790-799.pdf","page":5,"raw_title":"791.433 Film Amatir"}]'::jsonb,
            5,
            'Film indie masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '791.436'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '791.436',
            'Film Adaptasi, Genre Film',
            NULL,
            '791.436 Film Adaptasi, Genre Film',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '791.43' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Rekreasional dan Seni Pertunjukan"}]'::jsonb,
            '[{"file":"Kelas 790-799.pdf","page":5,"raw_title":"791.436 Film Adaptasi, Genre Film"}]'::jsonb,
            5,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '791.437'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '791.437',
            'Skenario Film, Skrip Film',
            NULL,
            '791.437 Skenario Film, Skrip Film',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '791.43' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Rekreasional dan Seni Pertunjukan"}]'::jsonb,
            '[{"file":"Kelas 790-799.pdf","page":6,"raw_title":"791.437 Skenario Film, Skrip Film"}]'::jsonb,
            6,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '791.4309'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '791.4309',
            'Sejarah Gambar Bergerak, Sejarah Bioskop, Sejarah Film',
            NULL,
            '791.4309 Sejarah Gambar Bergerak, Sejarah Bioskop, Sejarah Film',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '791.43' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Rekreasional dan Seni Pertunjukan"},{"type":"note","text":"Tambahkan notasi dari Tabel 2 atau Tabel 2 Perluasan Wilayah Indonesia apabila diperlukan."},{"type":"example","text":"Contoh: sejarah bioskop di Indonesia 791.4309598 , sejarah film di Indonesia 791.4309598 ."}]'::jsonb,
            '[{"file":"Kelas 790-799.pdf","page":5,"raw_title":"791.4309 Sejarah Gambar Bergerak, Sejarah Bioskop, Sejarah Film"}]'::jsonb,
            5,
            'Tambahkan notasi dari Tabel 2 atau Tabel 2 Perluasan Wilayah Indonesia apabila diperlukan.
Contoh: sejarah bioskop di Indonesia 791.4309598 , sejarah film di Indonesia 791.4309598 .'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '791.4334'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '791.4334',
            'Film Animasi',
            NULL,
            '791.4334 Film Animasi',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '791.433' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Rekreasional dan Seni Pertunjukan"},{"type":"note","text":"Film kartun, film cerita boneka masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 790-799.pdf","page":5,"raw_title":"791.4334 Film Animasi"}]'::jsonb,
            5,
            'Film kartun, film cerita boneka masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '791.4361'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '791.4361',
            'Film dengan Penampilan Tertentu',
            NULL,
            '791.4361 Film dengan Penampilan Tertentu',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '791.436' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Rekreasional dan Seni Pertunjukan"},{"type":"note","text":"Tambahkan pada nomor dasar 791.4361 dengan mengikuti angka 1 notasi 11 - 17 dari Tabel 3C."},{"type":"example","text":"Contoh: film horor 791.436164 (bukan 791.4361164), film komedi 791.43617 (bukan 791.436117)."}]'::jsonb,
            '[{"file":"Kelas 790-799.pdf","page":5,"raw_title":"791.4361 Film dengan Penampilan Tertentu"}]'::jsonb,
            5,
            'Tambahkan pada nomor dasar 791.4361 dengan mengikuti angka 1 notasi 11 - 17 dari Tabel 3C.
Contoh: film horor 791.436164 (bukan 791.4361164), film komedi 791.43617 (bukan 791.436117).'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '791.4375'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '791.4375',
            'Review Film, Tinjauan Film',
            NULL,
            '791.4375 Review Film, Tinjauan Film',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '791.437' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Rekreasional dan Seni Pertunjukan"}]'::jsonb,
            '[{"file":"Kelas 790-799.pdf","page":6,"raw_title":"791.4375 Review Film, Tinjauan Film"}]'::jsonb,
            6,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '791.43079'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '791.43079',
            'Kompetisi Film, Penghargaan Film',
            NULL,
            '791.43079 Kompetisi Film, Penghargaan Film',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '791.43' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Rekreasional dan Seni Pertunjukan"},{"type":"note","text":"Tambahkan pada nomor dasar 791.43079 notasi 3 - 9 dari Tabel 2 ."},{"type":"example","text":"Contoh: penghargaan film Piala Oscar di Amerika Serikat 791.4307973 ."}]'::jsonb,
            '[{"file":"Kelas 790-799.pdf","page":4,"raw_title":"791.43079 Kompetisi Film, Penghargaan Film"}]'::jsonb,
            4,
            'Tambahkan pada nomor dasar 791.43079 notasi 3 - 9 dari Tabel 2 .
Contoh: penghargaan film Piala Oscar di Amerika Serikat 791.4307973 .'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '791.43092'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '791.43092',
            'Aktor, Aktris, Artis Film',
            NULL,
            '791.43092 Aktor, Aktris, Artis Film',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '791.4309' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Rekreasional dan Seni Pertunjukan"},{"type":"note","text":"Pemain film, bintang film masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 790-799.pdf","page":5,"raw_title":"791.43092 Aktor, Aktris, Artis Film"}]'::jsonb,
            5,
            'Pemain film, bintang film masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '791.6609598'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '791.6609598',
            'Kontes Kecantikan di Indonesia',
            NULL,
            '791.6609598 Kontes Kecantikan di Indonesia',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '791.66' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Rekreasional dan Seni Pertunjukan"},{"type":"note","text":"Putri Indonesia masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 790-799.pdf","page":6,"raw_title":"791.6609598 Kontes Kecantikan di Indonesia"}]'::jsonb,
            6,
            'Putri Indonesia masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '791.43079598'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '791.43079598',
            'Kompetisi Film di Indonesia, Penghargaan Film di Indonesia',
            NULL,
            '791.43079598 Kompetisi Film di Indonesia, Penghargaan Film di Indonesia',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '791.43079' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Rekreasional dan Seni Pertunjukan"},{"type":"note","text":"Piala Citra masuk ke kelas ini."},{"type":"note","text":"Tambahkan pada nomor dasar 791.43079 notasi dari Tabel 2 Perluasan Wilayah Indonesia untuk lokasi yang lebih rinci."},{"type":"example","text":"Contoh: kompetisi film di kota Bandung 791.430795982432 , penghargaan film di kota Malang 791.430795982822 ."}]'::jsonb,
            '[{"file":"Kelas 790-799.pdf","page":5,"raw_title":"791.43079598 Kompetisi Film di Indonesia, Penghargaan Film di Indonesia"}]'::jsonb,
            5,
            'Piala Citra masuk ke kelas ini.
Tambahkan pada nomor dasar 791.43079 notasi dari Tabel 2 Perluasan Wilayah Indonesia untuk lokasi yang lebih rinci.
Contoh: kompetisi film di kota Bandung 791.430795982432 , penghargaan film di kota Malang 791.430795982822 .'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '791.430233092'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '791.430233092',
            'Sutradara Film',
            NULL,
            '791.430233092 Sutradara Film',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '791.43' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Rekreasional dan Seni Pertunjukan"}]'::jsonb,
            '[{"file":"Kelas 790-799.pdf","page":5,"raw_title":"791.430233092 Sutradara Film"}]'::jsonb,
            5,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '792.024'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '792.024',
            'Efek Khusus Teater',
            NULL,
            '792.024 Efek Khusus Teater',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '792.02' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Rekreasional dan Seni Pertunjukan"}]'::jsonb,
            '[{"file":"Kelas 790-799.pdf","page":7,"raw_title":"792.024 Efek Khusus Teater"}]'::jsonb,
            7,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '792.025'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '792.025',
            'Tata Panggung Teater',
            NULL,
            '792.025 Tata Panggung Teater',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '792.02' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Rekreasional dan Seni Pertunjukan"}]'::jsonb,
            '[{"file":"Kelas 790-799.pdf","page":7,"raw_title":"792.025 Tata Panggung Teater"},{"file":"Kelas 790-799.pdf","page":7,"raw_title":"792.025 Tata Kostum Teater"}]'::jsonb,
            7,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '792.026'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '792.026',
            'Tata Rias Teater',
            NULL,
            '792.026 Tata Rias Teater',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '792.02' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Rekreasional dan Seni Pertunjukan"}]'::jsonb,
            '[{"file":"Kelas 790-799.pdf","page":7,"raw_title":"792.026 Tata Rias Teater"}]'::jsonb,
            7,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '792.028'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '792.028',
            'Akting',
            NULL,
            '792.028 Akting',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '792.02' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Rekreasional dan Seni Pertunjukan"}]'::jsonb,
            '[{"file":"Kelas 790-799.pdf","page":8,"raw_title":"792.028 Akting"}]'::jsonb,
            8,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '792.62'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '792.62',
            'Koreografi Tari',
            NULL,
            '792.62 Koreografi Tari',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '792.6' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Rekreasional dan Seni Pertunjukan"},{"type":"exclusion_note","text":"Jangan digunakan untuk karya komprehensif tentang tari, menari dan tari-tarian; kelaskan di 792.8 ."},{"type":"exclusion_note","text":"Jangan digunakan untuk koreografi balet; kelaskan di 792.82 ."},{"type":"exclusion_note","text":"Jangan digunakan untuk tarian daerah; kelaskan di 793.3 ."}]'::jsonb,
            '[{"file":"Kelas 790-799.pdf","page":9,"raw_title":"792.62 Koreografi Tari"}]'::jsonb,
            9,
            'Jangan digunakan untuk karya komprehensif tentang tari, menari dan tari-tarian; kelaskan di 792.8 .
Jangan digunakan untuk koreografi balet; kelaskan di 792.82 .
Jangan digunakan untuk tarian daerah; kelaskan di 793.3 .'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '792.76'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '792.76',
            'Komedi Berdiri',
            NULL,
            '792.76 Komedi Berdiri',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '792.7' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Rekreasional dan Seni Pertunjukan"}]'::jsonb,
            '[{"file":"Kelas 790-799.pdf","page":9,"raw_title":"792.76 Komedi Berdiri"}]'::jsonb,
            9,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '792.78'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '792.78',
            'Tarian Teatrikal',
            NULL,
            '792.78 Tarian Teatrikal',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '792.7' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Rekreasional dan Seni Pertunjukan"},{"type":"note","text":"Tap dancing masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 790-799.pdf","page":9,"raw_title":"792.78 Tarian Teatrikal"}]'::jsonb,
            9,
            'Tap dancing masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '792.82'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '792.82',
            'Koreografi Balet',
            NULL,
            '792.82 Koreografi Balet',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '792.8' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Rekreasional dan Seni Pertunjukan"}]'::jsonb,
            '[{"file":"Kelas 790-799.pdf","page":10,"raw_title":"792.82 Koreografi Balet"}]'::jsonb,
            10,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '792.84'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '792.84',
            'Produksi Balet',
            NULL,
            '792.84 Produksi Balet',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '792.8' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Rekreasional dan Seni Pertunjukan"}]'::jsonb,
            '[{"file":"Kelas 790-799.pdf","page":10,"raw_title":"792.84 Produksi Balet"}]'::jsonb,
            10,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '792.5092'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '792.5092',
            'Pemain Drama, Pemain Sandiwara',
            NULL,
            '792.5092 Pemain Drama, Pemain Sandiwara',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '792.5' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Rekreasional dan Seni Pertunjukan"}]'::jsonb,
            '[{"file":"Kelas 790-799.pdf","page":9,"raw_title":"792.5092 Pemain Drama, Pemain Sandiwara"}]'::jsonb,
            9,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '792.028092'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '792.028092',
            'Pemain Teater',
            NULL,
            '792.028092 Pemain Teater',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '792.028' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Rekreasional dan Seni Pertunjukan"}]'::jsonb,
            '[{"file":"Kelas 790-799.pdf","page":8,"raw_title":"792.028092 Pemain Teater"}]'::jsonb,
            8,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '792.7028092'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '792.7028092',
            'Komedian, Pelawak',
            NULL,
            '792.7028092 Komedian, Pelawak',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '792.7' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Rekreasional dan Seni Pertunjukan"}]'::jsonb,
            '[{"file":"Kelas 790-799.pdf","page":9,"raw_title":"792.7028092 Komedian, Pelawak"}]'::jsonb,
            9,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '792.8028092'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '792.8028092',
            'Penari',
            NULL,
            '792.8028092 Penari',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '792.8' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Rekreasional dan Seni Pertunjukan"}]'::jsonb,
            '[{"file":"Kelas 790-799.pdf","page":10,"raw_title":"792.8028092 Penari"}]'::jsonb,
            10,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '793.73'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '793.73',
            'Teka-teki',
            NULL,
            '793.73 Teka-teki',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '793.7' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Rekreasional dan Seni Pertunjukan"},{"type":"note","text":"Teka-teki silang/TTS, anagram, scrabble, palindrome masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 790-799.pdf","page":11,"raw_title":"793.73 Teka-teki"}]'::jsonb,
            11,
            'Teka-teki silang/TTS, anagram, scrabble, palindrome masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '793.74'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '793.74',
            'Permainan yang Bersifat Matematis',
            NULL,
            '793.74 Permainan yang Bersifat Matematis',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '793.7' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Rekreasional dan Seni Pertunjukan"},{"type":"note","text":"Kubus rubik masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 790-799.pdf","page":11,"raw_title":"793.74 Permainan yang Bersifat Matematis"}]'::jsonb,
            11,
            'Kubus rubik masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '793.85'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '793.85',
            'Sulap Kartu, Tipuan Kartu',
            NULL,
            '793.85 Sulap Kartu, Tipuan Kartu',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '793.8' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Rekreasional dan Seni Pertunjukan"}]'::jsonb,
            '[{"file":"Kelas 790-799.pdf","page":11,"raw_title":"793.85 Sulap Kartu, Tipuan Kartu"}]'::jsonb,
            11,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '793.87'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '793.87',
            'Juggling',
            NULL,
            '793.87 Juggling',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '793.8' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Rekreasional dan Seni Pertunjukan"}]'::jsonb,
            '[{"file":"Kelas 790-799.pdf","page":11,"raw_title":"793.87 Juggling"}]'::jsonb,
            11,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '793.89'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '793.89',
            'Ventriloquisme',
            NULL,
            '793.89 Ventriloquisme',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '793.8' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Rekreasional dan Seni Pertunjukan"},{"type":"note","text":"Berbicara dalam perut masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 790-799.pdf","page":11,"raw_title":"793.89 Ventriloquisme"}]'::jsonb,
            11,
            'Berbicara dalam perut masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '793.92'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '793.92',
            'Permainan Perang-perangan',
            NULL,
            '793.92 Permainan Perang-perangan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '793.9' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Rekreasional dan Seni Pertunjukan"},{"type":"note","text":"Permainan war zone masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 790-799.pdf","page":12,"raw_title":"793.92 Permainan Perang-perangan"}]'::jsonb,
            12,
            'Permainan war zone masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '793.96'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '793.96',
            'Permainan Tali',
            NULL,
            '793.96 Permainan Tali',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '793.9' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Rekreasional dan Seni Pertunjukan"},{"type":"note","text":"Lompat tali, ayatori masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 790-799.pdf","page":12,"raw_title":"793.96 Permainan Tali"}]'::jsonb,
            12,
            'Lompat tali, ayatori masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '793.319'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '793.319',
            'Sejarah Tarian Daerah',
            NULL,
            '793.319 Sejarah Tarian Daerah',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '793.31' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Rekreasional dan Seni Pertunjukan"},{"type":"note","text":"Tambahkah pada nomor dasar 793.319 notasi 1 - 9 dari Tabel 2 ."},{"type":"example","text":"Contoh: tarian daerah dari Jerman 793.31943 ."}]'::jsonb,
            '[{"file":"Kelas 790-799.pdf","page":10,"raw_title":"793.319 Sejarah Tarian Daerah"},{"file":"Kelas 790-799.pdf","page":10,"raw_title":"793.319 Tarian Daerah di Lokasi Tertentu"}]'::jsonb,
            10,
            'Tambahkah pada nomor dasar 793.319 notasi 1 - 9 dari Tabel 2 .
Contoh: tarian daerah dari Jerman 793.31943 .'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '793.319598'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '793.319598',
            'Tari-tarian Daerah dari Indonesia',
            NULL,
            '793.319598 Tari-tarian Daerah dari Indonesia',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '793.319' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Rekreasional dan Seni Pertunjukan"},{"type":"note","text":"Tambahkan pada nomor dasar 793.319 notasi dari Tabel 2 Perluasan Wilayah Indonesia untuk lokasi yang lebih rinci."},{"type":"example","text":"Contoh: tari saman dari Aceh 793.31959811 , tari gambyong dari Jawa Tengah 793.31959826 , tari remo dari Jawa Timur 793.31959828 ,"},{"type":"note","text":"tari pendhet dari Bali 793.31959862 , dan lain-lain."}]'::jsonb,
            '[{"file":"Kelas 790-799.pdf","page":11,"raw_title":"793.319598 Tari-tarian Daerah dari Indonesia"}]'::jsonb,
            11,
            'Tambahkan pada nomor dasar 793.319 notasi dari Tabel 2 Perluasan Wilayah Indonesia untuk lokasi yang lebih rinci.
Contoh: tari saman dari Aceh 793.31959811 , tari gambyong dari Jawa Tengah 793.31959826 , tari remo dari Jawa Timur 793.31959828 ,
tari pendhet dari Bali 793.31959862 , dan lain-lain.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '794.12'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '794.12',
            'Strategi dan Taktik Permainan Catur',
            NULL,
            '794.12 Strategi dan Taktik Permainan Catur',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '794.1' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Rekreasional dan Seni Pertunjukan"}]'::jsonb,
            '[{"file":"Kelas 790-799.pdf","page":12,"raw_title":"794.12 Strategi dan Taktik Permainan Catur"}]'::jsonb,
            12,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '794.157'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '794.157',
            'Turnamen dan Kejuaraan Catur',
            NULL,
            '794.157 Turnamen dan Kejuaraan Catur',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '794.1' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Rekreasional dan Seni Pertunjukan"}]'::jsonb,
            '[{"file":"Kelas 790-799.pdf","page":12,"raw_title":"794.157 Turnamen dan Kejuaraan Catur"}]'::jsonb,
            12,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '794.172'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '794.172',
            'Permainan Catur dengan Komputer',
            NULL,
            '794.172 Permainan Catur dengan Komputer',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '794.1' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Rekreasional dan Seni Pertunjukan"}]'::jsonb,
            '[{"file":"Kelas 790-799.pdf","page":12,"raw_title":"794.172 Permainan Catur dengan Komputer"}]'::jsonb,
            12,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '794.822'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '794.822',
            'Arcade Game',
            NULL,
            '794.822 Arcade Game',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '794.8' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Rekreasional dan Seni Pertunjukan"}]'::jsonb,
            '[{"file":"Kelas 790-799.pdf","page":13,"raw_title":"794.822 Arcade Game"}]'::jsonb,
            13,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    RAISE NOTICE 'DDC 790–795 (Rekreasi, Pertunjukan, Hiburan & Permainan) Selesai: % baru dimasukkan, % dilewati.', v_inserted_count, v_skipped_count;
END $$;
