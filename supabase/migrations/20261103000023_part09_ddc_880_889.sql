-- ====================================================================
-- Maktabah Elektronik — DDC 880–889 (Kesusastraan Bahasa Yunani Klasik & Modern) (Bagian 09 dari 11)
-- Total Entri: 17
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
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '880'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '880',
            'Kesusastraan Yunani Klasik dan Kesusastraan Berbahasa Helenik',
            NULL,
            '880 Kesusastraan Yunani Klasik dan Kesusastraan Berbahasa Helenik',
            2,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '800' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kesusastraan Yunani Klasik dan Kesusastraan Berbahasa Helenik"},{"type":"note","text":"Karya komprehensif tentang sastra Helenik dan sastra Yunani Kuno masuk ke kelas ini."},{"type":"exclusion_note","text":"Jangan digunakan untuk karya komprehensif tentang bahasa dan sastra Yunani Klasik dan sastra Helenik; kelaskan di nomor 480."}]'::jsonb,
            '[{"file":"Kelas 880-889.pdf","page":1,"raw_title":"880 Kesusastraan Yunani Klasik dan Kesusastraan Berbahasa Helenik"}]'::jsonb,
            1,
            'Karya komprehensif tentang sastra Helenik dan sastra Yunani Kuno masuk ke kelas ini.
Jangan digunakan untuk karya komprehensif tentang bahasa dan sastra Yunani Klasik dan sastra Helenik; kelaskan di nomor 480.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '880.1 - 880.9'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '880.1 - 880.9',
            'Subdivisi Standar dari Kesusastraan Yunani Klasik',
            NULL,
            '880.1 - 880.9 Subdivisi Standar dari Kesusastraan Yunani Klasik',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '880' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'number_range',
            'verified',
            'pending',
            TRUE,
            FALSE,
            '[{"type":"group_header","text":"Kesusastraan Yunani Klasik dan Kesusastraan Berbahasa Helenik"}]'::jsonb,
            '[{"file":"Kelas 880-889.pdf","page":1,"raw_title":"880.1 - 880.9 Subdivisi Standar dari Kesusastraan Yunani Klasik"},{"file":"Kelas 880-889.pdf","page":1,"raw_title":"880.1 - 880.9 Subdivisi Standar dari Koleksi Kesusastraan Yunani Klasik dalam Lebih Dari Satu Bentuk"}]'::jsonb,
            1,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '880.03'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '880.03',
            'Kamus Sastra Yunani Klasik, Ensiklopedia Sastra Yunani Klasik, Konkordans Sastra Yunani Klasik',
            NULL,
            '880.03 Kamus Sastra Yunani Klasik, Ensiklopedia Sastra Yunani Klasik, Konkordans Sastra Yunani Klasik',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '880' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kesusastraan Yunani Klasik dan Kesusastraan Berbahasa Helenik"}]'::jsonb,
            '[{"file":"Kelas 880-889.pdf","page":1,"raw_title":"880.03 Kamus Sastra Yunani Klasik, Ensiklopedia Sastra Yunani Klasik, Konkordans Sastra Yunani Klasik"}]'::jsonb,
            1,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '880.05'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '880.05',
            'Terbitan Berseri Sastra Yunani Klasik, Terbitan Berkala Sastra Yunani Klasik',
            NULL,
            '880.05 Terbitan Berseri Sastra Yunani Klasik, Terbitan Berkala Sastra Yunani Klasik',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '880' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kesusastraan Yunani Klasik dan Kesusastraan Berbahasa Helenik"},{"type":"note","text":"Majalah sastra Yunani Klasik, jurnal sastra Yunani Klasik, buletin sastra Yunani Klasik masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 880-889.pdf","page":1,"raw_title":"880.05 Terbitan Berseri Sastra Yunani Klasik, Terbitan Berkala Sastra Yunani Klasik"}]'::jsonb,
            1,
            'Majalah sastra Yunani Klasik, jurnal sastra Yunani Klasik, buletin sastra Yunani Klasik masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '880.07'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '880.07',
            'Pendidikan Sastra Yunani Klasik, Pelatihan Sastra Yunani Klasik',
            NULL,
            '880.07 Pendidikan Sastra Yunani Klasik, Pelatihan Sastra Yunani Klasik',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '880' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kesusastraan Yunani Klasik dan Kesusastraan Berbahasa Helenik"}]'::jsonb,
            '[{"file":"Kelas 880-889.pdf","page":1,"raw_title":"880.07 Pendidikan Sastra Yunani Klasik, Pelatihan Sastra Yunani Klasik"}]'::jsonb,
            1,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '880.8'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '880.8',
            'Koleksi Sastra Yunani Klasik, Kumpulan Sastra Yunani Klasik',
            NULL,
            '880.8 Koleksi Sastra Yunani Klasik, Kumpulan Sastra Yunani Klasik',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '880' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kesusastraan Yunani Klasik dan Kesusastraan Berbahasa Helenik"},{"type":"note","text":"Keterangan: gunakan 808.8 bukan 880.08 untuk koleksi sastra Yunani Klasik."},{"type":"note","text":"Bentuk Khusus dari Kesusastraan Yunani Klasik"}]'::jsonb,
            '[{"file":"Kelas 880-889.pdf","page":1,"raw_title":"880.8 Koleksi Sastra Yunani Klasik, Kumpulan Sastra Yunani Klasik"}]'::jsonb,
            1,
            'Keterangan: gunakan 808.8 bukan 880.08 untuk koleksi sastra Yunani Klasik.
Bentuk Khusus dari Kesusastraan Yunani Klasik'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '880.09'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '880.09',
            'Sejarah Sastra Yunani Klasik',
            NULL,
            '880.09 Sejarah Sastra Yunani Klasik',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '880' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kesusastraan Yunani Klasik dan Kesusastraan Berbahasa Helenik"}]'::jsonb,
            '[{"file":"Kelas 880-889.pdf","page":1,"raw_title":"880.09 Sejarah Sastra Yunani Klasik"}]'::jsonb,
            1,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '881'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '881',
            'Puisi Yunani Klasik',
            NULL,
            '881 Puisi Yunani Klasik',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '880' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kesusastraan Yunani Klasik dan Kesusastraan Berbahasa Helenik"}]'::jsonb,
            '[{"file":"Kelas 880-889.pdf","page":2,"raw_title":"881 Puisi Yunani Klasik"}]'::jsonb,
            2,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '882'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '882',
            'Drama Yunani Klasik, Sandiwara Yunani Klasik',
            NULL,
            '882 Drama Yunani Klasik, Sandiwara Yunani Klasik',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '880' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kesusastraan Yunani Klasik dan Kesusastraan Berbahasa Helenik"}]'::jsonb,
            '[{"file":"Kelas 880-889.pdf","page":2,"raw_title":"882 Drama Yunani Klasik, Sandiwara Yunani Klasik"}]'::jsonb,
            2,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '883'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '883',
            'Fiksi Yunani Kuno, Prosa Yunani Klasik',
            NULL,
            '883 Fiksi Yunani Kuno, Prosa Yunani Klasik',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '880' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kesusastraan Yunani Klasik dan Kesusastraan Berbahasa Helenik"},{"type":"note","text":"Novel Yunani Klasik masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 880-889.pdf","page":2,"raw_title":"883 Fiksi Yunani Kuno, Prosa Yunani Klasik"}]'::jsonb,
            2,
            'Novel Yunani Klasik masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '884'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '884',
            'Esai Yunani Klasik',
            NULL,
            '884 Esai Yunani Klasik',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '880' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kesusastraan Yunani Klasik dan Kesusastraan Berbahasa Helenik"}]'::jsonb,
            '[{"file":"Kelas 880-889.pdf","page":2,"raw_title":"884 Esai Yunani Klasik"}]'::jsonb,
            2,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '885'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '885',
            'Pidato Yunani Klasik, Wacana Yunani Klasik',
            NULL,
            '885 Pidato Yunani Klasik, Wacana Yunani Klasik',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '880' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kesusastraan Yunani Klasik dan Kesusastraan Berbahasa Helenik"}]'::jsonb,
            '[{"file":"Kelas 880-889.pdf","page":2,"raw_title":"885 Pidato Yunani Klasik, Wacana Yunani Klasik"}]'::jsonb,
            2,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '886'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '886',
            'Surat-surat Yunani Klasik',
            NULL,
            '886 Surat-surat Yunani Klasik',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '880' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kesusastraan Yunani Klasik dan Kesusastraan Berbahasa Helenik"}]'::jsonb,
            '[{"file":"Kelas 880-889.pdf","page":2,"raw_title":"886 Surat-surat Yunani Klasik"}]'::jsonb,
            2,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '887'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '887',
            'Humor dan Satire Yunani Klasik',
            NULL,
            '887 Humor dan Satire Yunani Klasik',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '880' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kesusastraan Yunani Klasik dan Kesusastraan Berbahasa Helenik"}]'::jsonb,
            '[{"file":"Kelas 880-889.pdf","page":2,"raw_title":"887 Humor dan Satire Yunani Klasik"}]'::jsonb,
            2,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '888'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '888',
            'Aneka Ragam Karya Tulis Yunani Klasik',
            NULL,
            '888 Aneka Ragam Karya Tulis Yunani Klasik',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '880' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kesusastraan Yunani Klasik dan Kesusastraan Berbahasa Helenik"}]'::jsonb,
            '[{"file":"Kelas 880-889.pdf","page":2,"raw_title":"888 Aneka Ragam Karya Tulis Yunani Klasik"}]'::jsonb,
            2,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '889'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '889',
            'Kesusastraan Yunani Modern',
            NULL,
            '889 Kesusastraan Yunani Modern',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '880' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kesusastraan Yunani Klasik dan Kesusastraan Berbahasa Helenik"},{"type":"note","text":"Kesusastraan Katharevusa dan Demotic masuk ke kelas ini."},{"type":"note","text":"Tambahkan pada nomor dasar 889 notasi dari Tabel 3 ."},{"type":"example","text":"Contoh: puisi Yunani Modern 889.1, drama Yunani Modern 889.2, fiksi Yunani Modern 889.3, esai Yunani Modern 889.4, pidato Yunani"},{"type":"note","text":"Modern 889.5, surat-surat Yunani Modern 889.6, humor dan satire Yunani Modern 889.7, aneka ragam karya tulis Yunani Modern"},{"type":"note","text":"889.8."},{"type":"exclusion_note","text":"Jangan digunakan untuk karya komprehensif tentang bahasa dan sastra Yunani Modern; kelaskan di nomor 489."}]'::jsonb,
            '[{"file":"Kelas 880-889.pdf","page":2,"raw_title":"889 Kesusastraan Yunani Modern"}]'::jsonb,
            2,
            'Kesusastraan Katharevusa dan Demotic masuk ke kelas ini.
Tambahkan pada nomor dasar 889 notasi dari Tabel 3 .
Contoh: puisi Yunani Modern 889.1, drama Yunani Modern 889.2, fiksi Yunani Modern 889.3, esai Yunani Modern 889.4, pidato Yunani
Modern 889.5, surat-surat Yunani Modern 889.6, humor dan satire Yunani Modern 889.7, aneka ragam karya tulis Yunani Modern
889.8.
Jangan digunakan untuk karya komprehensif tentang bahasa dan sastra Yunani Modern; kelaskan di nomor 489.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '880.072'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '880.072',
            'Riset Penelitian Sastra Yunani Klasik',
            NULL,
            '880.072 Riset Penelitian Sastra Yunani Klasik',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '880.07' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kesusastraan Yunani Klasik dan Kesusastraan Berbahasa Helenik"}]'::jsonb,
            '[{"file":"Kelas 880-889.pdf","page":1,"raw_title":"880.072 Riset Penelitian Sastra Yunani Klasik"}]'::jsonb,
            1,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    RAISE NOTICE 'DDC 880–889 (Kesusastraan Bahasa Yunani Klasik & Modern) Selesai: % baru dimasukkan, % dilewati.', v_inserted_count, v_skipped_count;
END $$;
