-- ====================================================================
-- Maktabah Elektronik — DDC 375–379 (Perguruan Tinggi, Manajemen Sekolah & Regulasi) (Bagian 14 dari 16)
-- Total Entri: 47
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
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '375'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '375',
            'Kurikulum',
            NULL,
            '375 Kurikulum',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '370' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Pendidikan"},{"type":"note","text":"Kurikula."},{"type":"exclusion_note","text":"Jangan digunakan untuk kurikulum pendidikan dasar; kelaskan di 372.19."},{"type":"exclusion_note","text":"Jangan digunakan untuk kurikulum pendidikan lanjutan; kelaskan di 373.19."},{"type":"exclusion_note","text":"Jangan digunakan untuk kurikulum perguruan tinggi; kelaskan di 378.199."}]'::jsonb,
            '[{"file":"Kelas 370-379.pdf","page":25,"raw_title":"375 Kurikulum"}]'::jsonb,
            25,
            'Kurikula.
Jangan digunakan untuk kurikulum pendidikan dasar; kelaskan di 372.19.
Jangan digunakan untuk kurikulum pendidikan lanjutan; kelaskan di 373.19.
Jangan digunakan untuk kurikulum perguruan tinggi; kelaskan di 378.199.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '376'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '376',
            'Tidak digunakan',
            NULL,
            '376 Tidak digunakan',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '370' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'deprecated',
            'pending',
            TRUE,
            FALSE,
            '[{"type":"group_header","text":"Pendidikan"}]'::jsonb,
            '[{"file":"Kelas 370-379.pdf","page":26,"raw_title":"376 Tidak digunakan"}]'::jsonb,
            26,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '377'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '377',
            'Tidak digunakan',
            NULL,
            '377 Tidak digunakan',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '370' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'deprecated',
            'pending',
            TRUE,
            FALSE,
            '[{"type":"group_header","text":"Pendidikan"},{"type":"note","text":"Pendidikan Tinggi"}]'::jsonb,
            '[{"file":"Kelas 370-379.pdf","page":26,"raw_title":"377 Tidak digunakan"}]'::jsonb,
            26,
            'Pendidikan Tinggi'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '378'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '378',
            'Pendidikan Tinggi, Universitas',
            NULL,
            '378 Pendidikan Tinggi, Universitas',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '370' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Pendidikan"},{"type":"note","text":"Perguruan tinggi masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 370-379.pdf","page":26,"raw_title":"378 Pendidikan Tinggi, Universitas"}]'::jsonb,
            26,
            'Perguruan tinggi masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '379'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '379',
            'Peraturan-peraturan Pendidikan',
            NULL,
            '379 Peraturan-peraturan Pendidikan',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '370' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Pendidikan"}]'::jsonb,
            '[{"file":"Kelas 370-379.pdf","page":29,"raw_title":"379 Peraturan-peraturan Pendidikan"}]'::jsonb,
            29,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '375.0001'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '375.0001',
            'Filsafat dan Teori Kurikulum',
            NULL,
            '375.0001 Filsafat dan Teori Kurikulum',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '375' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Pendidikan"}]'::jsonb,
            '[{"file":"Kelas 370-379.pdf","page":25,"raw_title":"375.0001 Filsafat dan Teori Kurikulum"}]'::jsonb,
            25,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '375.001'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '375.001',
            'Perkembangan Kurikulum',
            NULL,
            '375.001 Perkembangan Kurikulum',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '375' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Pendidikan"},{"type":"note","text":"Perencanaan kurikulum masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 370-379.pdf","page":26,"raw_title":"375.001 Perkembangan Kurikulum"}]'::jsonb,
            26,
            'Perencanaan kurikulum masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '375.0001 - 375.0009'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '375.0001 - 375.0009',
            'Subdivisi Standar dari Kurikulum',
            NULL,
            '375.0001 - 375.0009 Subdivisi Standar dari Kurikulum',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '375' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'number_range',
            'verified',
            'pending',
            TRUE,
            FALSE,
            '[{"type":"group_header","text":"Pendidikan"}]'::jsonb,
            '[{"file":"Kelas 370-379.pdf","page":25,"raw_title":"375.0001 - 375.0009 Subdivisi Standar dari Kurikulum"}]'::jsonb,
            25,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '375.002'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '375.002',
            'Kurikulum Inti',
            NULL,
            '375.002 Kurikulum Inti',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '375' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Pendidikan"}]'::jsonb,
            '[{"file":"Kelas 370-379.pdf","page":26,"raw_title":"375.002 Kurikulum Inti"}]'::jsonb,
            26,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '375.0005'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '375.0005',
            'Terbitan Berseri Kurikulum, Terbitan Berkala Kurikulum',
            NULL,
            '375.0005 Terbitan Berseri Kurikulum, Terbitan Berkala Kurikulum',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '375' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Pendidikan"},{"type":"note","text":"Majalah kurikulum, jurnal kurikulum, buletin kurikulum masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 370-379.pdf","page":26,"raw_title":"375.0005 Terbitan Berseri Kurikulum, Terbitan Berkala Kurikulum"}]'::jsonb,
            26,
            'Majalah kurikulum, jurnal kurikulum, buletin kurikulum masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '375.006'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '375.006',
            'Perubahan Kurikulum, Evaluasi Kurikulum',
            NULL,
            '375.006 Perubahan Kurikulum, Evaluasi Kurikulum',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '375' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Pendidikan"}]'::jsonb,
            '[{"file":"Kelas 370-379.pdf","page":26,"raw_title":"375.006 Perubahan Kurikulum, Evaluasi Kurikulum"}]'::jsonb,
            26,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '375.009'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '375.009',
            'Sejarah Kurikulum, Lokasi Geografis Tertentu Kurikulum',
            NULL,
            '375.009 Sejarah Kurikulum, Lokasi Geografis Tertentu Kurikulum',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '375' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Pendidikan"},{"type":"note","text":"Tambahkan notasi dari Tabel 2 atau Tabel 2 Perluasan Wilayah Indonesia apabila diperlukan."},{"type":"example","text":"Contoh: kurikulum di Indonesia 375.009598, sejarah kurikulum di indonesia 375.009598."},{"type":"note","text":"Perkembangan Kurikulum"}]'::jsonb,
            '[{"file":"Kelas 370-379.pdf","page":26,"raw_title":"375.009 Sejarah Kurikulum, Lokasi Geografis Tertentu Kurikulum"}]'::jsonb,
            26,
            'Tambahkan notasi dari Tabel 2 atau Tabel 2 Perluasan Wilayah Indonesia apabila diperlukan.
Contoh: kurikulum di Indonesia 375.009598, sejarah kurikulum di indonesia 375.009598.
Perkembangan Kurikulum'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '375.00025'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '375.00025',
            'Direktori Kurikulum',
            NULL,
            '375.00025 Direktori Kurikulum',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '375' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Pendidikan"}]'::jsonb,
            '[{"file":"Kelas 370-379.pdf","page":26,"raw_title":"375.00025 Direktori Kurikulum"}]'::jsonb,
            26,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '378.001'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '378.001',
            'Filsafat dan Teori Pendidikan Tinggi',
            NULL,
            '378.001 Filsafat dan Teori Pendidikan Tinggi',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '378' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Pendidikan"}]'::jsonb,
            '[{"file":"Kelas 370-379.pdf","page":26,"raw_title":"378.001 Filsafat dan Teori Pendidikan Tinggi"}]'::jsonb,
            26,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '378.1'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '378.1',
            'Organisasi dan Aktivitas di Perguruan Tinggi',
            NULL,
            '378.1 Organisasi dan Aktivitas di Perguruan Tinggi',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '378' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Pendidikan"},{"type":"note","text":"Otonomi universitas masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 370-379.pdf","page":27,"raw_title":"378.1 Organisasi dan Aktivitas di Perguruan Tinggi"}]'::jsonb,
            27,
            'Otonomi universitas masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '378.001 - 379.008'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '378.001 - 379.008',
            'Subdivisi Standar dari Pendidikan Tinggi',
            NULL,
            '378.001 - 379.008 Subdivisi Standar dari Pendidikan Tinggi',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '378' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'number_range',
            'verified',
            'pending',
            TRUE,
            FALSE,
            '[{"type":"group_header","text":"Pendidikan"}]'::jsonb,
            '[{"file":"Kelas 370-379.pdf","page":26,"raw_title":"378.001 - 379.008 Subdivisi Standar dari Pendidikan Tinggi"}]'::jsonb,
            26,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '378.2'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '378.2',
            'Gelar Akademik, Gelar Akademis',
            NULL,
            '378.2 Gelar Akademik, Gelar Akademis',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '378' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Pendidikan"}]'::jsonb,
            '[{"file":"Kelas 370-379.pdf","page":28,"raw_title":"378.2 Gelar Akademik, Gelar Akademis"}]'::jsonb,
            28,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '378.3'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '378.3',
            'Bantuan untuk Mahasiswa',
            NULL,
            '378.3 Bantuan untuk Mahasiswa',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '378' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Pendidikan"},{"type":"note","text":"Biaya kuliah, bantuan biaya kuliah masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 370-379.pdf","page":28,"raw_title":"378.3 Bantuan untuk Mahasiswa"}]'::jsonb,
            28,
            'Biaya kuliah, bantuan biaya kuliah masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '378.4 - 378.9'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '378.4 - 378.9',
            'Pendidikan Tinggi di Lokasi Tertentu',
            NULL,
            '378.4 - 378.9 Pendidikan Tinggi di Lokasi Tertentu',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '378' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'number_range',
            'verified',
            'pending',
            TRUE,
            FALSE,
            '[{"type":"group_header","text":"Pendidikan"},{"type":"note","text":"Sejarah perguruan tinggi, sejarah universitas masuk ke kelas ini."},{"type":"note","text":"Tambahkan pada nomor dasar 378 notasi 4 - 9 dari Tabel 2 ."},{"type":"example","text":"Contoh: pendidikan tinggi di Meksiko 378.72, universitas di Queensland Australia 378.943."}]'::jsonb,
            '[{"file":"Kelas 370-379.pdf","page":29,"raw_title":"378.4 - 378.9 Pendidikan Tinggi di Lokasi Tertentu"}]'::jsonb,
            29,
            'Sejarah perguruan tinggi, sejarah universitas masuk ke kelas ini.
Tambahkan pada nomor dasar 378 notasi 4 - 9 dari Tabel 2 .
Contoh: pendidikan tinggi di Meksiko 378.72, universitas di Queensland Australia 378.943.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '378.005'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '378.005',
            'Terbitan Berseri Pendidikan Tinggi, Terbitan Berkala Pendidikan Tinggi',
            NULL,
            '378.005 Terbitan Berseri Pendidikan Tinggi, Terbitan Berkala Pendidikan Tinggi',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '378' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Pendidikan"},{"type":"note","text":"Majalah pendidikan tinggi, jurnal pendidikan tinggi, buletin pendidikan tinggi masuk ke kelas ini."},{"type":"note","text":"Majalah perguruan tinggi, jurnal perguruan tinggi, buletin perguruan tinggi masuk ke kelas ini."},{"type":"note","text":"Majalah universitas, jurnal universitas, buletin universitas masuk ke kelas ini."},{"type":"note","text":"Organisasi dan Aktivitas di Perguruan Tinggi"}]'::jsonb,
            '[{"file":"Kelas 370-379.pdf","page":27,"raw_title":"378.005 Terbitan Berseri Pendidikan Tinggi, Terbitan Berkala Pendidikan Tinggi"}]'::jsonb,
            27,
            'Majalah pendidikan tinggi, jurnal pendidikan tinggi, buletin pendidikan tinggi masuk ke kelas ini.
Majalah perguruan tinggi, jurnal perguruan tinggi, buletin perguruan tinggi masuk ke kelas ini.
Majalah universitas, jurnal universitas, buletin universitas masuk ke kelas ini.
Organisasi dan Aktivitas di Perguruan Tinggi'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '378.0025'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '378.0025',
            'Direktori Pendidikan Tinggi',
            NULL,
            '378.0025 Direktori Pendidikan Tinggi',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '378' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Pendidikan"},{"type":"note","text":"Direktori perguruan tinggi, direktori universitas masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 370-379.pdf","page":27,"raw_title":"378.0025 Direktori Pendidikan Tinggi"}]'::jsonb,
            27,
            'Direktori perguruan tinggi, direktori universitas masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '378.598'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '378.598',
            'Pendidikan Tinggi di Indonesia, Perguruan Tinggi di Indonesia',
            NULL,
            '378.598 Pendidikan Tinggi di Indonesia, Perguruan Tinggi di Indonesia',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '378' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Pendidikan"},{"type":"note","text":"Universitas-universitas di Indonesia masuk ke kelas ini."},{"type":"note","text":"Begitu juga sejarah perguruan tinggi di Indonesia, sejarah universitas di Indonesia."},{"type":"note","text":"Tambahkan pada nomor dasar 378 notasi dari Tabel 2 Perluasan Wilayah Indonesia untuk lokasi yang lebih rinci."},{"type":"example","text":"Contoh: pendidikan tinggi di Kota Palembang 378.59816162, universitas di Kota Bandung 378.5982432."},{"type":"note","text":"Peraturan-peraturan Pendidikan"}]'::jsonb,
            '[{"file":"Kelas 370-379.pdf","page":29,"raw_title":"378.598 Pendidikan Tinggi di Indonesia, Perguruan Tinggi di Indonesia"}]'::jsonb,
            29,
            'Universitas-universitas di Indonesia masuk ke kelas ini.
Begitu juga sejarah perguruan tinggi di Indonesia, sejarah universitas di Indonesia.
Tambahkan pada nomor dasar 378 notasi dari Tabel 2 Perluasan Wilayah Indonesia untuk lokasi yang lebih rinci.
Contoh: pendidikan tinggi di Kota Palembang 378.59816162, universitas di Kota Bandung 378.5982432.
Peraturan-peraturan Pendidikan'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '379.1'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '379.1',
            'Elemen Pendukung Pendidikan',
            NULL,
            '379.1 Elemen Pendukung Pendidikan',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '379' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Pendidikan"},{"type":"note","text":"Bantuan dan pengawasan pemerintah untuk pendidikan masuk ke kelas ini."},{"type":"note","text":"Begitu juga pengawasan pendidikan."}]'::jsonb,
            '[{"file":"Kelas 370-379.pdf","page":29,"raw_title":"379.1 Elemen Pendukung Pendidikan"}]'::jsonb,
            29,
            'Bantuan dan pengawasan pemerintah untuk pendidikan masuk ke kelas ini.
Begitu juga pengawasan pendidikan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '379.2'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '379.2',
            'Peraturan Khusus Lainnya tentang Pendidikan Negeri',
            NULL,
            '379.2 Peraturan Khusus Lainnya tentang Pendidikan Negeri',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '379' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Pendidikan"}]'::jsonb,
            '[{"file":"Kelas 370-379.pdf","page":30,"raw_title":"379.2 Peraturan Khusus Lainnya tentang Pendidikan Negeri"}]'::jsonb,
            30,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '379.3'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '379.3',
            'Peraturan Khusus Lainnya tentang Pendidikan Swasta',
            NULL,
            '379.3 Peraturan Khusus Lainnya tentang Pendidikan Swasta',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '379' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Pendidikan"}]'::jsonb,
            '[{"file":"Kelas 370-379.pdf","page":30,"raw_title":"379.3 Peraturan Khusus Lainnya tentang Pendidikan Swasta"}]'::jsonb,
            30,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '379.4 - 379.9'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '379.4 - 379.9',
            'Peraturan-peraturan Pendidikan di Lokasi Tertentu',
            NULL,
            '379.4 - 379.9 Peraturan-peraturan Pendidikan di Lokasi Tertentu',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '379' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'number_range',
            'verified',
            'pending',
            TRUE,
            FALSE,
            '[{"type":"group_header","text":"Pendidikan"},{"type":"note","text":"Tambahkan pada nomor dasar 379 notasi 4 - 9 dari Tabel 2 ."},{"type":"example","text":"Contoh: peraturan pendidikan di Amerika Serikat 379.73."}]'::jsonb,
            '[{"file":"Kelas 370-379.pdf","page":30,"raw_title":"379.4 - 379.9 Peraturan-peraturan Pendidikan di Lokasi Tertentu"}]'::jsonb,
            30,
            'Tambahkan pada nomor dasar 379 notasi 4 - 9 dari Tabel 2 .
Contoh: peraturan pendidikan di Amerika Serikat 379.73.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '379.598'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '379.598',
            'Peraturan-peraturan Pendidikan di Indonesia',
            NULL,
            '379.598 Peraturan-peraturan Pendidikan di Indonesia',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '379' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Pendidikan"},{"type":"note","text":"Undang-Undang tentang Sistem Pendidikan Nasional/UU Sisdiknas masuk ke kelas ini."},{"type":"note","text":"Begitu juga situasi dan kondisi umum pendidikan di Indonesia."},{"type":"note","text":"Tambahkan pada nomor dasar 379.598 notasi dari Tabel 2 Perluasan Wilayah Indonesia untuk lokasi yang lebih rinci."},{"type":"example","text":"Contoh: peraturan pendidikan di Kota Denpasar 379.5986221."}]'::jsonb,
            '[{"file":"Kelas 370-379.pdf","page":30,"raw_title":"379.598 Peraturan-peraturan Pendidikan di Indonesia"}]'::jsonb,
            30,
            'Undang-Undang tentang Sistem Pendidikan Nasional/UU Sisdiknas masuk ke kelas ini.
Begitu juga situasi dan kondisi umum pendidikan di Indonesia.
Tambahkan pada nomor dasar 379.598 notasi dari Tabel 2 Perluasan Wilayah Indonesia untuk lokasi yang lebih rinci.
Contoh: peraturan pendidikan di Kota Denpasar 379.5986221.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '378.11'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '378.11',
            'Personal Universitas, Personal Perguruan Tinggi',
            NULL,
            '378.11 Personal Universitas, Personal Perguruan Tinggi',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '378.1' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Pendidikan"},{"type":"note","text":"Staf perguruan tinggi, personal perguruan tinggi masuk ke kelas ini."},{"type":"note","text":"Begitu juga dosen pengajar, staf, mahasiswa."}]'::jsonb,
            '[{"file":"Kelas 370-379.pdf","page":27,"raw_title":"378.11 Personal Universitas, Personal Perguruan Tinggi"}]'::jsonb,
            27,
            'Staf perguruan tinggi, personal perguruan tinggi masuk ke kelas ini.
Begitu juga dosen pengajar, staf, mahasiswa.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '378.12'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '378.12',
            'Fakultas, Perkuliahan',
            NULL,
            '378.12 Fakultas, Perkuliahan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '378.1' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Pendidikan"}]'::jsonb,
            '[{"file":"Kelas 370-379.pdf","page":27,"raw_title":"378.12 Fakultas, Perkuliahan"}]'::jsonb,
            27,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '378.15'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '378.15',
            'Tingkatan Tertentu dalam Perguruan Tinggi',
            NULL,
            '378.15 Tingkatan Tertentu dalam Perguruan Tinggi',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '378.1' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Pendidikan"}]'::jsonb,
            '[{"file":"Kelas 370-379.pdf","page":27,"raw_title":"378.15 Tingkatan Tertentu dalam Perguruan Tinggi"}]'::jsonb,
            27,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '378.17'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '378.17',
            'Metode Perkuliahan, Metode Pengajaran Perguruan Tinggi',
            NULL,
            '378.17 Metode Perkuliahan, Metode Pengajaran Perguruan Tinggi',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '378.1' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Pendidikan"}]'::jsonb,
            '[{"file":"Kelas 370-379.pdf","page":28,"raw_title":"378.17 Metode Perkuliahan, Metode Pengajaran Perguruan Tinggi"}]'::jsonb,
            28,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '378.34'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '378.34',
            'Beasiswa Perguruan Tinggi',
            NULL,
            '378.34 Beasiswa Perguruan Tinggi',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '378.3' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Pendidikan"},{"type":"note","text":"Bidik misi masuk ke kelas ini."},{"type":"exclusion_note","text":"Jangan digunakan untuk beasiswa murid; kelaskan di 371.223."}]'::jsonb,
            '[{"file":"Kelas 370-379.pdf","page":28,"raw_title":"378.34 Beasiswa Perguruan Tinggi"}]'::jsonb,
            28,
            'Bidik misi masuk ke kelas ini.
Jangan digunakan untuk beasiswa murid; kelaskan di 371.223.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '378.37'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '378.37',
            'Praktik Kerja Lapangan',
            NULL,
            '378.37 Praktik Kerja Lapangan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '378.3' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Pendidikan"}]'::jsonb,
            '[{"file":"Kelas 370-379.pdf","page":28,"raw_title":"378.37 Praktik Kerja Lapangan"}]'::jsonb,
            28,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '378.101'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '378.101',
            'Administrasi Universitas, Administrasi Kampus',
            NULL,
            '378.101 Administrasi Universitas, Administrasi Kampus',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '378.1' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Pendidikan"},{"type":"note","text":"Administrasi perguruan tinggi, administrasi perkuliahan, keuangan perguruan tinggi, kalender akademik, peraturan perguruan tinggi,"},{"type":"note","text":"manajemen perguruan tinggi masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 370-379.pdf","page":27,"raw_title":"378.101 Administrasi Universitas, Administrasi Kampus"}]'::jsonb,
            27,
            'Administrasi perguruan tinggi, administrasi perkuliahan, keuangan perguruan tinggi, kalender akademik, peraturan perguruan tinggi,
manajemen perguruan tinggi masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '378.121'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '378.121',
            'Status Akademik, Status Akademis',
            NULL,
            '378.121 Status Akademik, Status Akademis',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '378.12' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Pendidikan"}]'::jsonb,
            '[{"file":"Kelas 370-379.pdf","page":27,"raw_title":"378.121 Status Akademik, Status Akademis"}]'::jsonb,
            27,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '378.154'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '378.154',
            'Sarjana Strata Satu, S1',
            NULL,
            '378.154 Sarjana Strata Satu, S1',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '378.15' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Pendidikan"}]'::jsonb,
            '[{"file":"Kelas 370-379.pdf","page":27,"raw_title":"378.154 Sarjana Strata Satu, S1"}]'::jsonb,
            27,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '378.155'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '378.155',
            'Sarjana Strata Dua, S2',
            NULL,
            '378.155 Sarjana Strata Dua, S2',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '378.15' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Pendidikan"},{"type":"note","text":"Program master, doktor masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 370-379.pdf","page":28,"raw_title":"378.155 Sarjana Strata Dua, S2"}]'::jsonb,
            28,
            'Program master, doktor masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '378.175'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '378.175',
            'Metode Perkuliahan Ekstensi',
            NULL,
            '378.175 Metode Perkuliahan Ekstensi',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '378.17' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Pendidikan"},{"type":"note","text":"Metode Pendidikan Terbuka dan Pendidikan Jarak Jauh untuk perguruan tinggi masuk ke kelas ini."},{"type":"note","text":"Begitu juga Universitas Terbuka/UT."}]'::jsonb,
            '[{"file":"Kelas 370-379.pdf","page":28,"raw_title":"378.175 Metode Perkuliahan Ekstensi"}]'::jsonb,
            28,
            'Metode Pendidikan Terbuka dan Pendidikan Jarak Jauh untuk perguruan tinggi masuk ke kelas ini.
Begitu juga Universitas Terbuka/UT.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '378.177'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '378.177',
            'Metode Perkuliahan Seminar',
            NULL,
            '378.177 Metode Perkuliahan Seminar',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '378.17' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Pendidikan"}]'::jsonb,
            '[{"file":"Kelas 370-379.pdf","page":28,"raw_title":"378.177 Metode Perkuliahan Seminar"}]'::jsonb,
            28,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '378.199'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '378.199',
            'Kurikulum Perguruan Tinggi',
            NULL,
            '378.199 Kurikulum Perguruan Tinggi',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '378.1' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Pendidikan"}]'::jsonb,
            '[{"file":"Kelas 370-379.pdf","page":28,"raw_title":"378.199 Kurikulum Perguruan Tinggi"}]'::jsonb,
            28,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '378.1542'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '378.1542',
            'Diploma',
            NULL,
            '378.1542 Diploma',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '378.154' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Pendidikan"},{"type":"note","text":"Ahli madya masuk ke kelas ini."},{"type":"note","text":"Begitu juga pendidikan vokasi."}]'::jsonb,
            '[{"file":"Kelas 370-379.pdf","page":28,"raw_title":"378.1542 Diploma"}]'::jsonb,
            28,
            'Ahli madya masuk ke kelas ini.
Begitu juga pendidikan vokasi.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '379.11'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '379.11',
            'Anggaran Pendidikan',
            NULL,
            '379.11 Anggaran Pendidikan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '379.1' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Pendidikan"},{"type":"note","text":"Karya komprehensif tentang anggaran pendidikan masuk ke kelas ini."},{"type":"note","text":"Begitu juga subsidi pendidikan, dana pendidikan."}]'::jsonb,
            '[{"file":"Kelas 370-379.pdf","page":29,"raw_title":"379.11 Anggaran Pendidikan"}]'::jsonb,
            29,
            'Karya komprehensif tentang anggaran pendidikan masuk ke kelas ini.
Begitu juga subsidi pendidikan, dana pendidikan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '379.15'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '379.15',
            'Kontrol Pendidikan, Pengawasan Pendidikan',
            NULL,
            '379.15 Kontrol Pendidikan, Pengawasan Pendidikan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '379.1' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Pendidikan"},{"type":"note","text":"Supervisi pendidikan masuk ke kelas ini."},{"type":"note","text":"Begitu juga otonomi pendidikan."}]'::jsonb,
            '[{"file":"Kelas 370-379.pdf","page":30,"raw_title":"379.15 Kontrol Pendidikan, Pengawasan Pendidikan"}]'::jsonb,
            30,
            'Supervisi pendidikan masuk ke kelas ini.
Begitu juga otonomi pendidikan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '379.24'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '379.24',
            'Kebijakan Literasi, Program Literasi',
            NULL,
            '379.24 Kebijakan Literasi, Program Literasi',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '379.2' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Pendidikan"}]'::jsonb,
            '[{"file":"Kelas 370-379.pdf","page":30,"raw_title":"379.24 Kebijakan Literasi, Program Literasi"}]'::jsonb,
            30,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '379.121'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '379.121',
            'Bantuan untuk Pendidikan Umum',
            NULL,
            '379.121 Bantuan untuk Pendidikan Umum',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '379.1' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Pendidikan"}]'::jsonb,
            '[{"file":"Kelas 370-379.pdf","page":29,"raw_title":"379.121 Bantuan untuk Pendidikan Umum"}]'::jsonb,
            29,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '379.129'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '379.129',
            'Bantuan Pendidikan dari Dunia Internasional',
            NULL,
            '379.129 Bantuan Pendidikan dari Dunia Internasional',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '379.1' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Pendidikan"},{"type":"note","text":"Tambahkan pada nomor dasar 379.129 notasi 1 - 9 dari Tabel 2 ."},{"type":"note","text":"Tambahkan \"0\" apabila melibatkan dua negara."},{"type":"example","text":"Contoh: beasiswa bantuan Pemerintah Prancis untuk Indonesia 379.129440598."}]'::jsonb,
            '[{"file":"Kelas 370-379.pdf","page":29,"raw_title":"379.129 Bantuan Pendidikan dari Dunia Internasional"}]'::jsonb,
            29,
            'Tambahkan pada nomor dasar 379.129 notasi 1 - 9 dari Tabel 2 .
Tambahkan "0" apabila melibatkan dua negara.
Contoh: beasiswa bantuan Pemerintah Prancis untuk Indonesia 379.129440598.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '379.158'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '379.158',
            'Sekolah Standar, Akreditasi Sekolah',
            NULL,
            '379.158 Sekolah Standar, Akreditasi Sekolah',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '379.15' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Pendidikan"},{"type":"note","text":"Akreditasi perguruan tinggi, akreditasi pendidikan, akreditasi lembaga pendidikan masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 370-379.pdf","page":30,"raw_title":"379.158 Sekolah Standar, Akreditasi Sekolah"}]'::jsonb,
            30,
            'Akreditasi perguruan tinggi, akreditasi pendidikan, akreditasi lembaga pendidikan masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    RAISE NOTICE 'DDC 375–379 (Perguruan Tinggi, Manajemen Sekolah & Regulasi) Selesai: % baru dimasukkan, % dilewati.', v_inserted_count, v_skipped_count;
END $$;
