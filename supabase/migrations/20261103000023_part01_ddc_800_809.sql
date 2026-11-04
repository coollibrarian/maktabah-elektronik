-- ====================================================================
-- Maktabah Elektronik — DDC 800–809 (Kesusastraan Umum, Retorika & Aneka Ragam Sastra) (Bagian 01 dari 11)
-- Total Entri: 59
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
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '801'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '801',
            'Filsafat dan Teori Kesusastraan',
            NULL,
            '801 Filsafat dan Teori Kesusastraan',
            2,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '800' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kesusastraan"},{"type":"note","text":"Teori karya sastra masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 800-809.pdf","page":1,"raw_title":"801 Filsafat dan Teori Kesusastraan"}]'::jsonb,
            1,
            'Teori karya sastra masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '801 - 807'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '801 - 807',
            'Subdivisi Standar dari Kesusastraan',
            NULL,
            '801 - 807 Subdivisi Standar dari Kesusastraan',
            2,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '800' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'number_range',
            'verified',
            'pending',
            TRUE,
            FALSE,
            '[{"type":"group_header","text":"Kesusastraan"}]'::jsonb,
            '[{"file":"Kelas 800-809.pdf","page":1,"raw_title":"801 - 807 Subdivisi Standar dari Kesusastraan"}]'::jsonb,
            1,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '802'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '802',
            'Aneka Ragam tentang Kesusastraan, Aneka ragam tentang karya sastra',
            NULL,
            '802 Aneka Ragam tentang Kesusastraan, Aneka ragam tentang karya sastra',
            2,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '800' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kesusastraan"}]'::jsonb,
            '[{"file":"Kelas 800-809.pdf","page":2,"raw_title":"802 Aneka Ragam tentang Kesusastraan, Aneka ragam tentang karya sastra"}]'::jsonb,
            2,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '803'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '803',
            'Kamus Kesusastraan, Ensiklopedia Kesusastraan, Konkordans Kesusastraan',
            NULL,
            '803 Kamus Kesusastraan, Ensiklopedia Kesusastraan, Konkordans Kesusastraan',
            2,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '800' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kesusastraan"},{"type":"note","text":"Kamus sastra, ensiklopedia sastra, konkordans sastra masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 800-809.pdf","page":2,"raw_title":"803 Kamus Kesusastraan, Ensiklopedia Kesusastraan, Konkordans Kesusastraan"}]'::jsonb,
            2,
            'Kamus sastra, ensiklopedia sastra, konkordans sastra masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '804'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '804',
            'Tidak Digunakan',
            NULL,
            '804 Tidak Digunakan',
            2,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '800' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'deprecated',
            'pending',
            TRUE,
            FALSE,
            '[{"type":"group_header","text":"Kesusastraan"}]'::jsonb,
            '[{"file":"Kelas 800-809.pdf","page":2,"raw_title":"804 Tidak Digunakan"}]'::jsonb,
            2,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '805'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '805',
            'Terbitan Berseri Kesusastraan, Terbitan Berkala Kesusastraan',
            NULL,
            '805 Terbitan Berseri Kesusastraan, Terbitan Berkala Kesusastraan',
            2,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '800' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kesusastraan"},{"type":"note","text":"Majalah kesusastraan, jurnal kesusastraan, buletin kesusastraan, majalah sastra, jurnal sastra, buletin sastra masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 800-809.pdf","page":2,"raw_title":"805 Terbitan Berseri Kesusastraan, Terbitan Berkala Kesusastraan"}]'::jsonb,
            2,
            'Majalah kesusastraan, jurnal kesusastraan, buletin kesusastraan, majalah sastra, jurnal sastra, buletin sastra masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '806'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '806',
            'Organisasi an Manajemen Kesusastraan',
            NULL,
            '806 Organisasi an Manajemen Kesusastraan',
            2,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '800' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kesusastraan"},{"type":"note","text":"Organisasi sastrawan lokal, nasional maupun internasional masuk ke kelas ini."},{"type":"example","text":"Contoh: Forum Lingkar Pena/FLP, dan lain-lain."}]'::jsonb,
            '[{"file":"Kelas 800-809.pdf","page":2,"raw_title":"806 Organisasi an Manajemen Kesusastraan"}]'::jsonb,
            2,
            'Organisasi sastrawan lokal, nasional maupun internasional masuk ke kelas ini.
Contoh: Forum Lingkar Pena/FLP, dan lain-lain.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '807'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '807',
            'Pendidikan Kesusastraan, Pendidikan Sastra, Pelatihan Kesusastraan, Pelatihan Sastra',
            NULL,
            '807 Pendidikan Kesusastraan, Pendidikan Sastra, Pelatihan Kesusastraan, Pelatihan Sastra',
            2,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '800' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kesusastraan"},{"type":"exclusion_note","text":"Jangan digunakan untuk pendidikan kesusastraan tertentu; kelaskan di 810 - 890 ."}]'::jsonb,
            '[{"file":"Kelas 800-809.pdf","page":2,"raw_title":"807 Pendidikan Kesusastraan, Pendidikan Sastra, Pelatihan Kesusastraan, Pelatihan Sastra"}]'::jsonb,
            2,
            'Jangan digunakan untuk pendidikan kesusastraan tertentu; kelaskan di 810 - 890 .'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '808'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '808',
            'Retorik, Retorika, dan Kumpulan Karya Sastra Lebih dari Dua Kesusastraan',
            NULL,
            '808 Retorik, Retorika, dan Kumpulan Karya Sastra Lebih dari Dua Kesusastraan',
            2,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '800' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kesusastraan"},{"type":"note","text":"Retorika: penggunaan efektif untuk bahasa."},{"type":"note","text":"Retorika dan kumpulan karya sastra atau retorika saja masuk ke kelas ini."},{"type":"note","text":"Begitu juga komposisi sastra, karangan sastra."},{"type":"note","text":"Begitu juga paragraf."},{"type":"exclusion_note","text":"Jangan digunakan untuk kumpulan karya sastra; kelaskan di 808.8 ."}]'::jsonb,
            '[{"file":"Kelas 800-809.pdf","page":3,"raw_title":"808 Retorik, Retorika, dan Kumpulan Karya Sastra Lebih dari Dua Kesusastraan"}]'::jsonb,
            3,
            'Retorika: penggunaan efektif untuk bahasa.
Retorika dan kumpulan karya sastra atau retorika saja masuk ke kelas ini.
Begitu juga komposisi sastra, karangan sastra.
Begitu juga paragraf.
Jangan digunakan untuk kumpulan karya sastra; kelaskan di 808.8 .'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '809'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '809',
            'Penulis, Pengarang, Sejarah, Deskripsi, dan Penilaian Kritis Karya Sastra Lebih dari Dua Kesusastraan',
            NULL,
            '809 Penulis, Pengarang, Sejarah, Deskripsi, dan Penilaian Kritis Karya Sastra Lebih dari Dua Kesusastraan',
            2,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '800' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kesusastraan"},{"type":"note","text":"Sejarah kesusastraan, sejarah sastra masuk ke kelas ini."},{"type":"note","text":"Begitu juga kajian kritis kesusastraan lebih dari satu pengarang."}]'::jsonb,
            '[{"file":"Kelas 800-809.pdf","page":7,"raw_title":"809 Penulis, Pengarang, Sejarah, Deskripsi, dan Penilaian Kritis Karya Sastra Lebih dari Dua Kesusastraan"}]'::jsonb,
            7,
            'Sejarah kesusastraan, sejarah sastra masuk ke kelas ini.
Begitu juga kajian kritis kesusastraan lebih dari satu pengarang.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '801.2'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '801.2',
            'Nilai-nilai dan Pengaruh Kesusastraan',
            NULL,
            '801.2 Nilai-nilai dan Pengaruh Kesusastraan',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '801' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kesusastraan"},{"type":"note","text":"Nilai sastra, pengaruh sastra, efek sastra masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 800-809.pdf","page":1,"raw_title":"801.2 Nilai-nilai dan Pengaruh Kesusastraan"}]'::jsonb,
            1,
            'Nilai sastra, pengaruh sastra, efek sastra masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '801.92'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '801.92',
            'Psikologi Kesusastraan, Psikologi Sastra',
            NULL,
            '801.92 Psikologi Kesusastraan, Psikologi Sastra',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '801' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kesusastraan"}]'::jsonb,
            '[{"file":"Kelas 800-809.pdf","page":1,"raw_title":"801.92 Psikologi Kesusastraan, Psikologi Sastra"}]'::jsonb,
            1,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '801.93'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '801.93',
            'Estetika Kesusastraan, Estetika Sastra',
            NULL,
            '801.93 Estetika Kesusastraan, Estetika Sastra',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '801' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kesusastraan"}]'::jsonb,
            '[{"file":"Kelas 800-809.pdf","page":1,"raw_title":"801.93 Estetika Kesusastraan, Estetika Sastra"}]'::jsonb,
            1,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '801.95'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '801.95',
            'Kritik dan Apresiasi Kesusastraan',
            NULL,
            '801.95 Kritik dan Apresiasi Kesusastraan',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '801' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kesusastraan"},{"type":"note","text":"Kritik dan apresiasi sastra masuk ke kelas ini."},{"type":"example","text":"Contoh: kritik karya sastra karya HB. Jassin."}]'::jsonb,
            '[{"file":"Kelas 800-809.pdf","page":1,"raw_title":"801.95 Kritik dan Apresiasi Kesusastraan"}]'::jsonb,
            1,
            'Kritik dan apresiasi sastra masuk ke kelas ini.
Contoh: kritik karya sastra karya HB. Jassin.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '802.02'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '802.02',
            'Sinopsis Kesusastraan, Sinopsis Sastra',
            NULL,
            '802.02 Sinopsis Kesusastraan, Sinopsis Sastra',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '802' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kesusastraan"},{"type":"note","text":"Sinopsis buku masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 800-809.pdf","page":2,"raw_title":"802.02 Sinopsis Kesusastraan, Sinopsis Sastra"}]'::jsonb,
            2,
            'Sinopsis buku masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '802.25'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '802.25',
            'Direktori Kesusastraan, Direktori Sastra',
            NULL,
            '802.25 Direktori Kesusastraan, Direktori Sastra',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '802' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kesusastraan"}]'::jsonb,
            '[{"file":"Kelas 800-809.pdf","page":2,"raw_title":"802.25 Direktori Kesusastraan, Direktori Sastra"}]'::jsonb,
            2,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '807.2'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '807.2',
            'Riset Penelitian Kesusastraan, Riset Penelitian Sastra',
            NULL,
            '807.2 Riset Penelitian Kesusastraan, Riset Penelitian Sastra',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '807' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kesusastraan"},{"type":"exclusion_note","text":"Jangan digunakan untuk riset penelitian kesusastraan tertentu; kelaskan di 810 - 890 ."},{"type":"note","text":"Retorik, Retorika, dan Kumpulan Karya Sastra Lebih dari Dua Kesusastraan"}]'::jsonb,
            '[{"file":"Kelas 800-809.pdf","page":2,"raw_title":"807.2 Riset Penelitian Kesusastraan, Riset Penelitian Sastra"}]'::jsonb,
            2,
            'Jangan digunakan untuk riset penelitian kesusastraan tertentu; kelaskan di 810 - 890 .
Retorik, Retorika, dan Kumpulan Karya Sastra Lebih dari Dua Kesusastraan'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '808.1'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '808.1',
            'Retorika Puisi',
            NULL,
            '808.1 Retorika Puisi',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '808' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kesusastraan"},{"type":"note","text":"Prosodi masuk ke kelas ini."},{"type":"exclusion_note","text":"Jangan digunakan untuk puisi dalam kesusastraan Indonesia; kelaskan di 899.2211 atau nomor opsional 811 ."},{"type":"exclusion_note","text":"Jangan digunakan untuk puisi dalam kesusastraan Inggris; kelaskan di 821 , dan lain-lain sesuai dengan bahasa kesusastraan masing-"},{"type":"note","text":"masing."}]'::jsonb,
            '[{"file":"Kelas 800-809.pdf","page":4,"raw_title":"808.1 Retorika Puisi"}]'::jsonb,
            4,
            'Prosodi masuk ke kelas ini.
Jangan digunakan untuk puisi dalam kesusastraan Indonesia; kelaskan di 899.2211 atau nomor opsional 811 .
Jangan digunakan untuk puisi dalam kesusastraan Inggris; kelaskan di 821 , dan lain-lain sesuai dengan bahasa kesusastraan masing-
masing.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '808.02'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '808.02',
            'Kepenulisan dan Teknik Editorial, Kepengarangan dan Teknik Editorial',
            NULL,
            '808.02 Kepenulisan dan Teknik Editorial, Kepengarangan dan Teknik Editorial',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '808' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kesusastraan"},{"type":"note","text":"Karya komprehensif tentang menulis, mengarang, kepenulisan, dan kepengarangan masuk ke kelas ini."},{"type":"exclusion_note","text":"Jangan digunakan untuk penulis/pengarang; kelaskan di 809 ."}]'::jsonb,
            '[{"file":"Kelas 800-809.pdf","page":3,"raw_title":"808.02 Kepenulisan dan Teknik Editorial, Kepengarangan dan Teknik Editorial"}]'::jsonb,
            3,
            'Karya komprehensif tentang menulis, mengarang, kepenulisan, dan kepengarangan masuk ke kelas ini.
Jangan digunakan untuk penulis/pengarang; kelaskan di 809 .'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '808.2'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '808.2',
            'Retorika Drama, Retorika Sandiwara',
            NULL,
            '808.2 Retorika Drama, Retorika Sandiwara',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '808' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kesusastraan"},{"type":"exclusion_note","text":"Jangan digunakan untuk drama dan sandiwara dalam kesusastraan Indonesia; kelaskan di 899.2212 atau nomor opsional 812 ."},{"type":"exclusion_note","text":"Jangan digunakan untuk drama dan sandiwara dalam kesusastraan Inggris; kelaskan di 822 , dan lain-lain sesuai dengan bahasa"},{"type":"note","text":"kesusastraan masing-masing."}]'::jsonb,
            '[{"file":"Kelas 800-809.pdf","page":4,"raw_title":"808.2 Retorika Drama, Retorika Sandiwara"}]'::jsonb,
            4,
            'Jangan digunakan untuk drama dan sandiwara dalam kesusastraan Indonesia; kelaskan di 899.2212 atau nomor opsional 812 .
Jangan digunakan untuk drama dan sandiwara dalam kesusastraan Inggris; kelaskan di 822 , dan lain-lain sesuai dengan bahasa
kesusastraan masing-masing.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '808.3'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '808.3',
            'Retorika Fiksi',
            NULL,
            '808.3 Retorika Fiksi',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '808' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kesusastraan"},{"type":"exclusion_note","text":"Jangan digunakan untuk fiksi dalam kesusastraan Indonesia; kelaskan di 899.2213 atau nomor opsional 813 ."},{"type":"exclusion_note","text":"Jangan digunakan untuk fiksi dalam kesusastraan Inggris; kelaskan di 823 , dan lain-lain sesuai dengan bahasa kesusastraan masing-"},{"type":"note","text":"masing."}]'::jsonb,
            '[{"file":"Kelas 800-809.pdf","page":4,"raw_title":"808.3 Retorika Fiksi"}]'::jsonb,
            4,
            'Jangan digunakan untuk fiksi dalam kesusastraan Indonesia; kelaskan di 899.2213 atau nomor opsional 813 .
Jangan digunakan untuk fiksi dalam kesusastraan Inggris; kelaskan di 823 , dan lain-lain sesuai dengan bahasa kesusastraan masing-
masing.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '808.4'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '808.4',
            'Retorika Esai',
            NULL,
            '808.4 Retorika Esai',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '808' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kesusastraan"},{"type":"exclusion_note","text":"Jangan digunakan untuk esai dalam kesusastraan Indonesia; kelaskan di 899.2214 atau nomor opsional 814 ."},{"type":"exclusion_note","text":"Jangan digunakan untuk esai dalam kesusastraan Inggris; kelaskan di 824 , dan lain-lain sesuai dengan bahasa kesusastraan masing-"},{"type":"note","text":"masing."}]'::jsonb,
            '[{"file":"Kelas 800-809.pdf","page":4,"raw_title":"808.4 Retorika Esai"}]'::jsonb,
            4,
            'Jangan digunakan untuk esai dalam kesusastraan Indonesia; kelaskan di 899.2214 atau nomor opsional 814 .
Jangan digunakan untuk esai dalam kesusastraan Inggris; kelaskan di 824 , dan lain-lain sesuai dengan bahasa kesusastraan masing-
masing.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '808.5'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '808.5',
            'Retorika Pidato, Retorika Wacana',
            NULL,
            '808.5 Retorika Pidato, Retorika Wacana',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '808' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kesusastraan"},{"type":"note","text":"Teknik ekspresi lisan masuk ke kelas ini."},{"type":"exclusion_note","text":"Jangan digunakan untuk pidato dalam kesusastraanjuga Indonesia; kelaskan di 899.2215 atau nomor opsional 815 ."},{"type":"exclusion_note","text":"Jangan digunakan untuk pidato dalam kesusastraan Inggris; kelaskan di 825 , dan lain-lain sesuai dengan bahasa kesusastraan masing-"},{"type":"note","text":"masing."}]'::jsonb,
            '[{"file":"Kelas 800-809.pdf","page":5,"raw_title":"808.5 Retorika Pidato, Retorika Wacana"}]'::jsonb,
            5,
            'Teknik ekspresi lisan masuk ke kelas ini.
Jangan digunakan untuk pidato dalam kesusastraanjuga Indonesia; kelaskan di 899.2215 atau nomor opsional 815 .
Jangan digunakan untuk pidato dalam kesusastraan Inggris; kelaskan di 825 , dan lain-lain sesuai dengan bahasa kesusastraan masing-
masing.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '808.6'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '808.6',
            'Retorika Sastra, Retorika Kesusastraan, Retorika Surat-surat, Retorika Persuratan',
            NULL,
            '808.6 Retorika Sastra, Retorika Kesusastraan, Retorika Surat-surat, Retorika Persuratan',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '808' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kesusastraan"},{"type":"exclusion_note","text":"Jangan digunakan untuk surat dalam kesusastraan Indonesia; kelaskan di 899.2216 atau nomor opsional 816 ."},{"type":"exclusion_note","text":"Jangan digunakan untuk surat dalam kesusastraan Inggris; kelaskan di 826 , dan lain-lain sesuai dengan bahasa kesusastraan masing-"},{"type":"note","text":"masing."}]'::jsonb,
            '[{"file":"Kelas 800-809.pdf","page":5,"raw_title":"808.6 Retorika Sastra, Retorika Kesusastraan, Retorika Surat-surat, Retorika Persuratan"}]'::jsonb,
            5,
            'Jangan digunakan untuk surat dalam kesusastraan Indonesia; kelaskan di 899.2216 atau nomor opsional 816 .
Jangan digunakan untuk surat dalam kesusastraan Inggris; kelaskan di 826 , dan lain-lain sesuai dengan bahasa kesusastraan masing-
masing.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '808.7'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '808.7',
            'Retorika Humor dan Satire',
            NULL,
            '808.7 Retorika Humor dan Satire',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '808' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kesusastraan"},{"type":"note","text":"Retorika parodi masuk ke kelas ini."},{"type":"exclusion_note","text":"Jangan digunakan untuk humor dalam kesusastraan Indonesia; kelaskan di 899.2217 atau nomor opsional 817 ."},{"type":"exclusion_note","text":"Jangan digunakan untuk humor dalam kesusastraan Inggris; kelaskan di 827 , dan lain-lain sesuai dengan bahasa kesusastraan"},{"type":"note","text":"masing-masing."},{"type":"exclusion_note","text":"Jangan digunakan untuk kumpulan anekdot; kelaskan di 808.882 ."},{"type":"note","text":"Koleksi Karya Sastra Lebih dari Dua Kesusastraan"}]'::jsonb,
            '[{"file":"Kelas 800-809.pdf","page":5,"raw_title":"808.7 Retorika Humor dan Satire"}]'::jsonb,
            5,
            'Retorika parodi masuk ke kelas ini.
Jangan digunakan untuk humor dalam kesusastraan Indonesia; kelaskan di 899.2217 atau nomor opsional 817 .
Jangan digunakan untuk humor dalam kesusastraan Inggris; kelaskan di 827 , dan lain-lain sesuai dengan bahasa kesusastraan
masing-masing.
Jangan digunakan untuk kumpulan anekdot; kelaskan di 808.882 .
Koleksi Karya Sastra Lebih dari Dua Kesusastraan'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '808.8'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '808.8',
            'Koleksi Karya Sastra Lebih dari Dua Kesusastraan',
            NULL,
            '808.8 Koleksi Karya Sastra Lebih dari Dua Kesusastraan',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '808' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kesusastraan"},{"type":"note","text":"Estetika, apresiasi, ciri dan sifat, komposisi, teori mengenai bentuk kesusastraan tertentu; teknik, teori, sejarah kritik bentuk"},{"type":"note","text":"kesusastraan tertentu masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 800-809.pdf","page":6,"raw_title":"808.8 Koleksi Karya Sastra Lebih dari Dua Kesusastraan"}]'::jsonb,
            6,
            'Estetika, apresiasi, ciri dan sifat, komposisi, teori mengenai bentuk kesusastraan tertentu; teknik, teori, sejarah kritik bentuk
kesusastraan tertentu masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '808.032'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '808.032',
            'Bentuk-bentuk Pidato',
            NULL,
            '808.032 Bentuk-bentuk Pidato',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '808' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kesusastraan"},{"type":"note","text":"Metafora, kiasan masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 800-809.pdf","page":3,"raw_title":"808.032 Bentuk-bentuk Pidato"}]'::jsonb,
            3,
            'Metafora, kiasan masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '808.036'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '808.036',
            'Narasi',
            NULL,
            '808.036 Narasi',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '808' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kesusastraan"}]'::jsonb,
            '[{"file":"Kelas 800-809.pdf","page":3,"raw_title":"808.036 Narasi"}]'::jsonb,
            3,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '808.062'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '808.062',
            'Abstrak dan Ringkasan Kesusastraan, Abstrak dan Ringkasan Sastra',
            NULL,
            '808.062 Abstrak dan Ringkasan Kesusastraan, Abstrak dan Ringkasan Sastra',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '808' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kesusastraan"}]'::jsonb,
            '[{"file":"Kelas 800-809.pdf","page":3,"raw_title":"808.062 Abstrak dan Ringkasan Kesusastraan, Abstrak dan Ringkasan Sastra"}]'::jsonb,
            3,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '808.066'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '808.066',
            'Teknik Penulisan Profesional, Teknik Penulisan Ilmiah',
            NULL,
            '808.066 Teknik Penulisan Profesional, Teknik Penulisan Ilmiah',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '808' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kesusastraan"},{"type":"note","text":"Penulisan untuk penerbitan masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 800-809.pdf","page":3,"raw_title":"808.066 Teknik Penulisan Profesional, Teknik Penulisan Ilmiah"}]'::jsonb,
            3,
            'Penulisan untuk penerbitan masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '808.067'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '808.067',
            'Kesusastraan untuk Orang Dewasa, Sastra untuk Orang Dewasa',
            NULL,
            '808.067 Kesusastraan untuk Orang Dewasa, Sastra untuk Orang Dewasa',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '808' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kesusastraan"}]'::jsonb,
            '[{"file":"Kelas 800-809.pdf","page":4,"raw_title":"808.067 Kesusastraan untuk Orang Dewasa, Sastra untuk Orang Dewasa"}]'::jsonb,
            4,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '808.068'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '808.068',
            'Kesusastraan untuk Anak-anak, Sastra untuk Anak-anak',
            NULL,
            '808.068 Kesusastraan untuk Anak-anak, Sastra untuk Anak-anak',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '808' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kesusastraan"},{"type":"note","text":"Retorika untuk Bentuk Kesusastraan Khusus"}]'::jsonb,
            '[{"file":"Kelas 800-809.pdf","page":4,"raw_title":"808.068 Kesusastraan untuk Anak-anak, Sastra untuk Anak-anak"}]'::jsonb,
            4,
            'Retorika untuk Bentuk Kesusastraan Khusus'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '809.1'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '809.1',
            'Pengarang Puisi, Penulis Puisi',
            NULL,
            '809.1 Pengarang Puisi, Penulis Puisi',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '809' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kesusastraan"},{"type":"note","text":"Kritik puisi masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 800-809.pdf","page":8,"raw_title":"809.1 Pengarang Puisi, Penulis Puisi"}]'::jsonb,
            8,
            'Kritik puisi masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '809.01 - 809.09'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '809.01 - 809.09',
            'Kesusastraan dari Periode Tertentu',
            NULL,
            '809.01 - 809.09 Kesusastraan dari Periode Tertentu',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '809' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'number_range',
            'verified',
            'pending',
            TRUE,
            FALSE,
            '[{"type":"group_header","text":"Kesusastraan"},{"type":"note","text":"Tambahkan pada nomor dasar 809.0 dengan mengikuti angka 090 notasi 0901 - 0905 dari Tabel 1 ."},{"type":"example","text":"Contoh: sastra dari abad ke-18 809.033 (bukan 809.09033)."}]'::jsonb,
            '[{"file":"Kelas 800-809.pdf","page":8,"raw_title":"809.01 - 809.09 Kesusastraan dari Periode Tertentu"}]'::jsonb,
            8,
            'Tambahkan pada nomor dasar 809.0 dengan mengikuti angka 090 notasi 0901 - 0905 dari Tabel 1 .
Contoh: sastra dari abad ke-18 809.033 (bukan 809.09033).'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '809.2'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '809.2',
            'Pengarang Drama, Penulis Drama',
            NULL,
            '809.2 Pengarang Drama, Penulis Drama',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '809' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kesusastraan"},{"type":"note","text":"Kritik drama masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 800-809.pdf","page":8,"raw_title":"809.2 Pengarang Drama, Penulis Drama"}]'::jsonb,
            8,
            'Kritik drama masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '809.3'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '809.3',
            'Pengarang Fiksi, Penulis Fiksi, Novelis',
            NULL,
            '809.3 Pengarang Fiksi, Penulis Fiksi, Novelis',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '809' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kesusastraan"},{"type":"note","text":"Kritik fiksi masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 800-809.pdf","page":8,"raw_title":"809.3 Pengarang Fiksi, Penulis Fiksi, Novelis"}]'::jsonb,
            8,
            'Kritik fiksi masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '809.4'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '809.4',
            'Pengarang Esai, Penulis Esai',
            NULL,
            '809.4 Pengarang Esai, Penulis Esai',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '809' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kesusastraan"},{"type":"note","text":"Kritik esai masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 800-809.pdf","page":8,"raw_title":"809.4 Pengarang Esai, Penulis Esai"}]'::jsonb,
            8,
            'Kritik esai masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '809.5'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '809.5',
            'Pengarang Pidato, Penulis Pidato',
            NULL,
            '809.5 Pengarang Pidato, Penulis Pidato',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '809' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kesusastraan"},{"type":"note","text":"Kritik pidato masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 800-809.pdf","page":8,"raw_title":"809.5 Pengarang Pidato, Penulis Pidato"}]'::jsonb,
            8,
            'Kritik pidato masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '809.6'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '809.6',
            'Pengarang Surat, Penulis Surat',
            NULL,
            '809.6 Pengarang Surat, Penulis Surat',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '809' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kesusastraan"},{"type":"note","text":"Kritik surat masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 800-809.pdf","page":8,"raw_title":"809.6 Pengarang Surat, Penulis Surat"}]'::jsonb,
            8,
            'Kritik surat masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '809.7'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '809.7',
            'Pengarang Humor dan Satire, Penulis Humor dan Satire',
            NULL,
            '809.7 Pengarang Humor dan Satire, Penulis Humor dan Satire',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '809' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kesusastraan"},{"type":"note","text":"Kritik humor dan satire masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 800-809.pdf","page":8,"raw_title":"809.7 Pengarang Humor dan Satire, Penulis Humor dan Satire"}]'::jsonb,
            8,
            'Kritik humor dan satire masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '809.8'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '809.8',
            'Kesusastraan untuk dan oleh Kelompok Orang Tertentu',
            NULL,
            '809.8 Kesusastraan untuk dan oleh Kelompok Orang Tertentu',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '809' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kesusastraan"},{"type":"note","text":"Tambahkan pada nomor dasar 809.8 notasi 928 - 9285 dari Tabel 3C."},{"type":"example","text":"Contoh: kesusastraan untuk anak-anak, kesusastraan oleh anak-anak 809.89282 ."}]'::jsonb,
            '[{"file":"Kelas 800-809.pdf","page":8,"raw_title":"809.8 Kesusastraan untuk dan oleh Kelompok Orang Tertentu"}]'::jsonb,
            8,
            'Tambahkan pada nomor dasar 809.8 notasi 928 - 9285 dari Tabel 3C.
Contoh: kesusastraan untuk anak-anak, kesusastraan oleh anak-anak 809.89282 .'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '809.98'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '809.98',
            'Aneka Ragam Tulisan',
            NULL,
            '809.98 Aneka Ragam Tulisan',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '809' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kesusastraan"}]'::jsonb,
            '[{"file":"Kelas 800-809.pdf","page":9,"raw_title":"809.98 Aneka Ragam Tulisan"}]'::jsonb,
            9,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '808.025'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '808.025',
            'Plagiarisme, Plagiasi, Plagiat',
            NULL,
            '808.025 Plagiarisme, Plagiasi, Plagiat',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '808.02' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kesusastraan"},{"type":"note","text":"Karya interdisipliner tentang plagiarisme masuk ke kelas ini."},{"type":"note","text":"Begitu juga penjiplakan karya sastra, penjiplakan karya ilmiah."}]'::jsonb,
            '[{"file":"Kelas 800-809.pdf","page":3,"raw_title":"808.025 Plagiarisme, Plagiasi, Plagiat"}]'::jsonb,
            3,
            'Karya interdisipliner tentang plagiarisme masuk ke kelas ini.
Begitu juga penjiplakan karya sastra, penjiplakan karya ilmiah.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '808.51'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '808.51',
            'Kemampuan Berbicara di Depan Umum, Orasi',
            NULL,
            '808.51 Kemampuan Berbicara di Depan Umum, Orasi',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '808.5' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kesusastraan"},{"type":"note","text":"Kepandaian berbicara, kemampuan berpidato, kemampuan berorasi masuk ke kelas ini."},{"type":"note","text":"Begitu juga kemampuan berbicara untuk penyiaran."}]'::jsonb,
            '[{"file":"Kelas 800-809.pdf","page":5,"raw_title":"808.51 Kemampuan Berbicara di Depan Umum, Orasi"}]'::jsonb,
            5,
            'Kepandaian berbicara, kemampuan berpidato, kemampuan berorasi masuk ke kelas ini.
Begitu juga kemampuan berbicara untuk penyiaran.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '808.53'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '808.53',
            'Debat, Diskusi Publik',
            NULL,
            '808.53 Debat, Diskusi Publik',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '808.5' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kesusastraan"},{"type":"note","text":"Teknik berdebat, teknik berdiskusi masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 800-809.pdf","page":5,"raw_title":"808.53 Debat, Diskusi Publik"}]'::jsonb,
            5,
            'Teknik berdebat, teknik berdiskusi masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '808.54'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '808.54',
            'Resitasi, Pembacaan, Hafalan, Deklamasi',
            NULL,
            '808.54 Resitasi, Pembacaan, Hafalan, Deklamasi',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '808.5' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kesusastraan"}]'::jsonb,
            '[{"file":"Kelas 800-809.pdf","page":5,"raw_title":"808.54 Resitasi, Pembacaan, Hafalan, Deklamasi"}]'::jsonb,
            5,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '808.56'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '808.56',
            'Percakapan',
            NULL,
            '808.56 Percakapan',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '808.5' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kesusastraan"}]'::jsonb,
            '[{"file":"Kelas 800-809.pdf","page":5,"raw_title":"808.56 Percakapan"}]'::jsonb,
            5,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '808.81'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '808.81',
            'Koleksi Puisi Lebih dari Dua Kesusastraan',
            NULL,
            '808.81 Koleksi Puisi Lebih dari Dua Kesusastraan',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '808.8' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kesusastraan"},{"type":"exclusion_note","text":"Jangan digunakan untuk puisi dalam kesusastraan Indonesia; kelaskan di 899.2211 atau nomor opsional 811 ."},{"type":"exclusion_note","text":"Jangan digunakan untuk puisi dalam kesusastraan Inggris; kelaskan di 821 , dan lain-lain sesuai dengan bahasa kesusastraan masing-"},{"type":"note","text":"masing."}]'::jsonb,
            '[{"file":"Kelas 800-809.pdf","page":6,"raw_title":"808.81 Koleksi Puisi Lebih dari Dua Kesusastraan"}]'::jsonb,
            6,
            'Jangan digunakan untuk puisi dalam kesusastraan Indonesia; kelaskan di 899.2211 atau nomor opsional 811 .
Jangan digunakan untuk puisi dalam kesusastraan Inggris; kelaskan di 821 , dan lain-lain sesuai dengan bahasa kesusastraan masing-
masing.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '808.82'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '808.82',
            'Koleksi Drama Lebih dari Dua Kesusastraan',
            NULL,
            '808.82 Koleksi Drama Lebih dari Dua Kesusastraan',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '808.8' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kesusastraan"},{"type":"exclusion_note","text":"Jangan digunakan untuk drama dalam kesusastraan Indonesia; kelaskan di 899.2212 atau nomor opsional 812 ."},{"type":"exclusion_note","text":"Jangan digunakan untuk drama dalam kesusastraan Inggris; kelaskan di 822 , dan lain-lain sesuai dengan bahasa kesusastraan"},{"type":"note","text":"masing-masing."}]'::jsonb,
            '[{"file":"Kelas 800-809.pdf","page":6,"raw_title":"808.82 Koleksi Drama Lebih dari Dua Kesusastraan"}]'::jsonb,
            6,
            'Jangan digunakan untuk drama dalam kesusastraan Indonesia; kelaskan di 899.2212 atau nomor opsional 812 .
Jangan digunakan untuk drama dalam kesusastraan Inggris; kelaskan di 822 , dan lain-lain sesuai dengan bahasa kesusastraan
masing-masing.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '808.83'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '808.83',
            'Koleksi Fiksi Lebih dari Dua Kesusastraan',
            NULL,
            '808.83 Koleksi Fiksi Lebih dari Dua Kesusastraan',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '808.8' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kesusastraan"},{"type":"exclusion_note","text":"Jangan digunakan untuk fiksi dalam kesusastraan Indonesia; kelaskan di 899.2213 atau nomor opsional 813 ."},{"type":"exclusion_note","text":"Jangan digunakan untuk fiksi dalam kesusastraan Inggris; kelaskan di 823 , dan lain-lain sesuai dengan bahasa kesusastraan masing-"},{"type":"note","text":"masing."}]'::jsonb,
            '[{"file":"Kelas 800-809.pdf","page":6,"raw_title":"808.83 Koleksi Fiksi Lebih dari Dua Kesusastraan"}]'::jsonb,
            6,
            'Jangan digunakan untuk fiksi dalam kesusastraan Indonesia; kelaskan di 899.2213 atau nomor opsional 813 .
Jangan digunakan untuk fiksi dalam kesusastraan Inggris; kelaskan di 823 , dan lain-lain sesuai dengan bahasa kesusastraan masing-
masing.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '808.84'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '808.84',
            'Koleksi Esai Lebih dari Dua Kesusastraan',
            NULL,
            '808.84 Koleksi Esai Lebih dari Dua Kesusastraan',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '808.8' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kesusastraan"},{"type":"exclusion_note","text":"Jangan digunakan untuk esai dalam kesusastraan Indonesia; kelaskan di 899.2214 atau nomor opsional 814 ."},{"type":"exclusion_note","text":"Jangan digunakan untuk esai dalam kesusastraan Inggris; kelaskan di 824 , dan lain-lain sesuai dengan bahasa kesusastraan masing-"},{"type":"note","text":"masing."}]'::jsonb,
            '[{"file":"Kelas 800-809.pdf","page":6,"raw_title":"808.84 Koleksi Esai Lebih dari Dua Kesusastraan"}]'::jsonb,
            6,
            'Jangan digunakan untuk esai dalam kesusastraan Indonesia; kelaskan di 899.2214 atau nomor opsional 814 .
Jangan digunakan untuk esai dalam kesusastraan Inggris; kelaskan di 824 , dan lain-lain sesuai dengan bahasa kesusastraan masing-
masing.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '808.85'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '808.85',
            'Koleksi Pidato Lebih dari Dua Kesusastraan, Koleksi Wacana Lebih dari Dua Kesusastraan',
            NULL,
            '808.85 Koleksi Pidato Lebih dari Dua Kesusastraan, Koleksi Wacana Lebih dari Dua Kesusastraan',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '808.8' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kesusastraan"},{"type":"exclusion_note","text":"Jangan digunakan untuk pidato dalam bahasa Indonesia; kelaskan di 899.2215 atau nomor opsional 815 ."},{"type":"exclusion_note","text":"Jangan digunakan untuk pidato dalam kesusastraan Inggris; kelaskan di 825 , dan lain-lain sesuai dengan bahasa kesusastraan masing-"},{"type":"note","text":"masing."}]'::jsonb,
            '[{"file":"Kelas 800-809.pdf","page":7,"raw_title":"808.85 Koleksi Pidato Lebih dari Dua Kesusastraan, Koleksi Wacana Lebih dari Dua Kesusastraan"}]'::jsonb,
            7,
            'Jangan digunakan untuk pidato dalam bahasa Indonesia; kelaskan di 899.2215 atau nomor opsional 815 .
Jangan digunakan untuk pidato dalam kesusastraan Inggris; kelaskan di 825 , dan lain-lain sesuai dengan bahasa kesusastraan masing-
masing.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '808.86'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '808.86',
            'Koleksi Persuratan Lebih dari Dua Kesusastraan',
            NULL,
            '808.86 Koleksi Persuratan Lebih dari Dua Kesusastraan',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '808.8' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kesusastraan"},{"type":"exclusion_note","text":"Jangan digunakan untuk surat dalam bahasa Indonesia; kelaskan di 899.2216 atau nomor opsional 816 ."},{"type":"exclusion_note","text":"Jangan digunakan untuk surat dalam kesusastraan Inggris; kelaskan di 826 , dan lain-lain sesuai dengan bahasa kesusastraan masing-"},{"type":"note","text":"masing."}]'::jsonb,
            '[{"file":"Kelas 800-809.pdf","page":7,"raw_title":"808.86 Koleksi Persuratan Lebih dari Dua Kesusastraan"}]'::jsonb,
            7,
            'Jangan digunakan untuk surat dalam bahasa Indonesia; kelaskan di 899.2216 atau nomor opsional 816 .
Jangan digunakan untuk surat dalam kesusastraan Inggris; kelaskan di 826 , dan lain-lain sesuai dengan bahasa kesusastraan masing-
masing.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '808.87'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '808.87',
            'Koleksi Humor dan Satire Lebih dari Dua Kesusastraan',
            NULL,
            '808.87 Koleksi Humor dan Satire Lebih dari Dua Kesusastraan',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '808.8' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kesusastraan"},{"type":"exclusion_note","text":"Jangan digunakan untuk humor dalam kesusastraan Indonesia; kelaskan di 899.2217 atau nomor opsional 817 ."},{"type":"exclusion_note","text":"Jangan digunakan untuk humor dalam kesusastraan Inggris; kelaskan di 827 , dan lain-lain sesuai dengan bahasa kesusastraan"},{"type":"note","text":"masing-masing."}]'::jsonb,
            '[{"file":"Kelas 800-809.pdf","page":7,"raw_title":"808.87 Koleksi Humor dan Satire Lebih dari Dua Kesusastraan"}]'::jsonb,
            7,
            'Jangan digunakan untuk humor dalam kesusastraan Indonesia; kelaskan di 899.2217 atau nomor opsional 817 .
Jangan digunakan untuk humor dalam kesusastraan Inggris; kelaskan di 827 , dan lain-lain sesuai dengan bahasa kesusastraan
masing-masing.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '808.882'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '808.882',
            'Kumpulan Anekdot',
            NULL,
            '808.882 Kumpulan Anekdot',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '808.8' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kesusastraan"}]'::jsonb,
            '[{"file":"Kelas 800-809.pdf","page":7,"raw_title":"808.882 Kumpulan Anekdot"}]'::jsonb,
            7,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '808.887'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '808.887',
            'Karya Sastra Tanpa Identitas',
            NULL,
            '808.887 Karya Sastra Tanpa Identitas',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '808.8' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kesusastraan"},{"type":"note","text":"Sejarah, Deskripsi, dan Penilaian Kritis Karya Sastra Lebih dari Dua Kesusastraan"}]'::jsonb,
            '[{"file":"Kelas 800-809.pdf","page":7,"raw_title":"808.887 Karya Sastra Tanpa Identitas"}]'::jsonb,
            7,
            'Sejarah, Deskripsi, dan Penilaian Kritis Karya Sastra Lebih dari Dua Kesusastraan'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '808.066378'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '808.066378',
            'Teknik Penulisan Ilmiah untuk Pendidikan Tinggi',
            NULL,
            '808.066378 Teknik Penulisan Ilmiah untuk Pendidikan Tinggi',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '808.066' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kesusastraan"},{"type":"note","text":"Teknik penulisan laporan karya ilmiah, teknik penulisan skripsi, tesis, disertasi masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 800-809.pdf","page":3,"raw_title":"808.066378 Teknik Penulisan Ilmiah untuk Pendidikan Tinggi"}]'::jsonb,
            3,
            'Teknik penulisan laporan karya ilmiah, teknik penulisan skripsi, tesis, disertasi masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '808.543'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '808.543',
            'Mendongeng',
            NULL,
            '808.543 Mendongeng',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '808.54' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kesusastraan"}]'::jsonb,
            '[{"file":"Kelas 800-809.pdf","page":5,"raw_title":"808.543 Mendongeng"}]'::jsonb,
            5,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '808.8245'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '808.8245',
            'Koleksi Monolog Lebih dari Dua Kesusastraan',
            NULL,
            '808.8245 Koleksi Monolog Lebih dari Dua Kesusastraan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '808.82' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kesusastraan"}]'::jsonb,
            '[{"file":"Kelas 800-809.pdf","page":6,"raw_title":"808.8245 Koleksi Monolog Lebih dari Dua Kesusastraan"}]'::jsonb,
            6,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    RAISE NOTICE 'DDC 800–809 (Kesusastraan Umum, Retorika & Aneka Ragam Sastra) Selesai: % baru dimasukkan, % dilewati.', v_inserted_count, v_skipped_count;
END $$;
