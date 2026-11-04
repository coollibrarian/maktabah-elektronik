-- ====================================================================
-- Maktabah Elektronik — Bagian 1 (DDC 100-139)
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

    -- 3. Impor Baris demi Baris Sesuai Tingkat Hierarki
    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '101'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '101',
            'Teori Filsafat',
            NULL,
            '101 Teori Filsafat',
            2,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '100' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Filsafat"},{"type":"note","text":"Konsep filsafat, sifat tugas filsafat, metode filsafat masuk ke kelas ini."}]'::jsonb,
            '[{"pdf_file":"Kelas 100-109.pdf","pdf_page":1,"raw_title":"101 Teori Filsafat"}]'::jsonb,
            1,
            'Konsep filsafat, sifat tugas filsafat, metode filsafat masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '101 - 109'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '101 - 109',
            'Subdivisi Standar dari Filsafat',
            NULL,
            '101 - 109 Subdivisi Standar dari Filsafat',
            2,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '100' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'number_range',
            'pending_human_verification',
            'pending',
            TRUE,
            FALSE,
            '[{"type":"group_header","text":"Filsafat"}]'::jsonb,
            '[{"pdf_file":"Kelas 100-109.pdf","pdf_page":1,"raw_title":"101 - 109 Subdivisi Standar dari Filsafat"}]'::jsonb,
            1,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '102'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '102',
            'Aneka Ragam tentang Filsafat',
            NULL,
            '102 Aneka Ragam tentang Filsafat',
            2,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '100' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Filsafat"}]'::jsonb,
            '[{"pdf_file":"Kelas 100-109.pdf","pdf_page":1,"raw_title":"102 Aneka Ragam tentang Filsafat"}]'::jsonb,
            1,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '103'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '103',
            'Kamus Filsafat, Ensiklopedia Filsafat, Konkordans Filsafat',
            NULL,
            '103 Kamus Filsafat, Ensiklopedia Filsafat, Konkordans Filsafat',
            2,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '100' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Filsafat"}]'::jsonb,
            '[{"pdf_file":"Kelas 100-109.pdf","pdf_page":1,"raw_title":"103 Kamus Filsafat, Ensiklopedia Filsafat, Konkordans Filsafat"}]'::jsonb,
            1,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '104'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '104',
            'Tidak digunakan',
            NULL,
            '104 Tidak digunakan',
            2,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '100' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'deprecated',
            'pending',
            TRUE,
            FALSE,
            '[{"type":"group_header","text":"Filsafat"}]'::jsonb,
            '[{"pdf_file":"Kelas 100-109.pdf","pdf_page":1,"raw_title":"104 Tidak digunakan"}]'::jsonb,
            1,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '105'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '105',
            'Terbitan Berseri Filsafat, Terbitan Berkala Filsafat',
            NULL,
            '105 Terbitan Berseri Filsafat, Terbitan Berkala Filsafat',
            2,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '100' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Filsafat"},{"type":"note","text":"Majalah filsafat, jurnal filsafat, buletin filsafat masuk ke kelas ini."}]'::jsonb,
            '[{"pdf_file":"Kelas 100-109.pdf","pdf_page":1,"raw_title":"105 Terbitan Berseri Filsafat, Terbitan Berkala Filsafat"}]'::jsonb,
            1,
            'Majalah filsafat, jurnal filsafat, buletin filsafat masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '106'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '106',
            'Organisasi dan Manajemen Filsafat',
            NULL,
            '106 Organisasi dan Manajemen Filsafat',
            2,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '100' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Filsafat"}]'::jsonb,
            '[{"pdf_file":"Kelas 100-109.pdf","pdf_page":2,"raw_title":"106 Organisasi dan Manajemen Filsafat"}]'::jsonb,
            2,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '107'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '107',
            'Pendidikan Filsafat, Pelatihan Filsafat',
            NULL,
            '107 Pendidikan Filsafat, Pelatihan Filsafat',
            2,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '100' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Filsafat"},{"type":"note","text":"Pendidikan dan pengajaran filsafat masuk ke kelas ini."}]'::jsonb,
            '[{"pdf_file":"Kelas 100-109.pdf","pdf_page":2,"raw_title":"107 Pendidikan Filsafat, Pelatihan Filsafat"}]'::jsonb,
            2,
            'Pendidikan dan pengajaran filsafat masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '108'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '108',
            'Pengolahan Filsafat di antara Kelompok-kelompok Orang',
            NULL,
            '108 Pengolahan Filsafat di antara Kelompok-kelompok Orang',
            2,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '100' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Filsafat"}]'::jsonb,
            '[{"pdf_file":"Kelas 100-109.pdf","pdf_page":2,"raw_title":"108 Pengolahan Filsafat di antara Kelompok-kelompok Orang"}]'::jsonb,
            2,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '109'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '109',
            'Sejarah Filsafat',
            NULL,
            '109 Sejarah Filsafat',
            2,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '100' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Filsafat"},{"type":"note","text":"Sejarah filsafat tidak terbatas waktu dan tempat masuk ke kelas ini."}]'::jsonb,
            '[{"pdf_file":"Kelas 100-109.pdf","pdf_page":2,"raw_title":"109 Sejarah Filsafat"}]'::jsonb,
            2,
            'Sejarah filsafat tidak terbatas waktu dan tempat masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '110'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '110',
            'Metafisika',
            NULL,
            '110 Metafisika',
            2,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '100' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Metafisika"},{"type":"note","text":"Filsafat metafisika masuk ke kelas ini."},{"type":"note","text":"Metafisika: cabang filsafat yang mempelajari keberadaan, realitas dan penjelasan asal atau hakekat sesuatu."},{"type":"note","text":"Ontologi"}]'::jsonb,
            '[{"pdf_file":"Kelas 110-119.pdf","pdf_page":1,"raw_title":"110 Metafisika"}]'::jsonb,
            1,
            'Filsafat metafisika masuk ke kelas ini.
Metafisika: cabang filsafat yang mempelajari keberadaan, realitas dan penjelasan asal atau hakekat sesuatu.
Ontologi'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '121'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '121',
            'Epistemologi',
            NULL,
            '121 Epistemologi',
            2,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '100' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Epistemologi"},{"type":"note","text":"Epistemologi: cabang ilmu filsafat yang membahas tentang asal-usul, asal-muasal."},{"type":"note","text":"Filsafat pengetahuan, teori konherensi, teori kebenaran, filsafat kebenaran masuk ke kelas ini."}]'::jsonb,
            '[{"pdf_file":"Kelas 120-129.pdf","pdf_page":1,"raw_title":"121 Epistemologi"}]'::jsonb,
            1,
            'Epistemologi: cabang ilmu filsafat yang membahas tentang asal-usul, asal-muasal.
Filsafat pengetahuan, teori konherensi, teori kebenaran, filsafat kebenaran masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '122'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '122',
            'Hubungan Sebab Akibat',
            NULL,
            '122 Hubungan Sebab Akibat',
            2,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '100' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Epistemologi"}]'::jsonb,
            '[{"pdf_file":"Kelas 120-129.pdf","pdf_page":2,"raw_title":"122 Hubungan Sebab Akibat"}]'::jsonb,
            2,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '123'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '123',
            'Determinisme dan Indeterminisme',
            NULL,
            '123 Determinisme dan Indeterminisme',
            2,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '100' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Epistemologi"},{"type":"note","text":"Kontingensi masuk ke kelas ini."}]'::jsonb,
            '[{"pdf_file":"Kelas 120-129.pdf","pdf_page":2,"raw_title":"123 Determinisme dan Indeterminisme"}]'::jsonb,
            2,
            'Kontingensi masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '124'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '124',
            'Teleologi',
            NULL,
            '124 Teleologi',
            2,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '100' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Epistemologi"},{"type":"note","text":"Sebab final masuk ke kelas ini."}]'::jsonb,
            '[{"pdf_file":"Kelas 120-129.pdf","pdf_page":3,"raw_title":"124 Teleologi"}]'::jsonb,
            3,
            'Sebab final masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '125'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '125',
            'Tidak Digunakan',
            NULL,
            '125 Tidak Digunakan',
            2,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '100' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'deprecated',
            'pending',
            TRUE,
            FALSE,
            '[{"type":"group_header","text":"Epistemologi"}]'::jsonb,
            '[{"pdf_file":"Kelas 120-129.pdf","pdf_page":3,"raw_title":"125 Tidak Digunakan"}]'::jsonb,
            3,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '126'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '126',
            'Diri, Identitas, Personaliti',
            NULL,
            '126 Diri, Identitas, Personaliti',
            2,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '100' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Epistemologi"},{"type":"note","text":"Kepribadian, kesadaran diri sendiri, jati diri, konsep diri masuk ke kelas ini."}]'::jsonb,
            '[{"pdf_file":"Kelas 120-129.pdf","pdf_page":3,"raw_title":"126 Diri, Identitas, Personaliti"}]'::jsonb,
            3,
            'Kepribadian, kesadaran diri sendiri, jati diri, konsep diri masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '127'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '127',
            'Ketidaksadaran dan Alam Bawah Sadar',
            NULL,
            '127 Ketidaksadaran dan Alam Bawah Sadar',
            2,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '100' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Epistemologi"},{"type":"note","text":"Filsafat Kehidupan Manusia"}]'::jsonb,
            '[{"pdf_file":"Kelas 120-129.pdf","pdf_page":3,"raw_title":"127 Ketidaksadaran dan Alam Bawah Sadar"}]'::jsonb,
            3,
            'Filsafat Kehidupan Manusia'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '128'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '128',
            'Filsafat Kehidupan Manusia, Filsafat Kemanusiaan, Filsafat Manusia',
            NULL,
            '128 Filsafat Kehidupan Manusia, Filsafat Kemanusiaan, Filsafat Manusia',
            2,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '100' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Epistemologi"},{"type":"note","text":"Antropologi filsafat, karya komprehensif tentang filsafat kehidupan manusia masuk ke kelas ini."},{"type":"note","text":"Begitu juga perikemanusiaan."}]'::jsonb,
            '[{"pdf_file":"Kelas 120-129.pdf","pdf_page":3,"raw_title":"128 Filsafat Kehidupan Manusia, Filsafat Kemanusiaan, Filsafat Manusia"}]'::jsonb,
            3,
            'Antropologi filsafat, karya komprehensif tentang filsafat kehidupan manusia masuk ke kelas ini.
Begitu juga perikemanusiaan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '129'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '129',
            'Asal Mula dan Nasib Jiwa Manusia',
            NULL,
            '129 Asal Mula dan Nasib Jiwa Manusia',
            2,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '100' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Epistemologi"},{"type":"note","text":"Inkarnasi, reinkarnasi, kekekalan masuk ke kelas ini."}]'::jsonb,
            '[{"pdf_file":"Kelas 120-129.pdf","pdf_page":4,"raw_title":"129 Asal Mula dan Nasib Jiwa Manusia"}]'::jsonb,
            4,
            'Inkarnasi, reinkarnasi, kekekalan masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '130'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '130',
            'Parapsikologi dan Okultisme',
            NULL,
            '130 Parapsikologi dan Okultisme',
            2,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '100' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Parapsikologi dan Okultisme"},{"type":"note","text":"Karya komprehensif tentang parapsikologi, okultis, fenomena paranormal, penyalahgunaan ilmu gaib masuk ke kelas ini."}]'::jsonb,
            '[{"pdf_file":"Kelas 130-139.pdf","pdf_page":1,"raw_title":"130 Parapsikologi dan Okultisme"}]'::jsonb,
            1,
            'Karya komprehensif tentang parapsikologi, okultis, fenomena paranormal, penyalahgunaan ilmu gaib masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '102.5'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '102.5',
            'Direktori Filsafat',
            NULL,
            '102.5 Direktori Filsafat',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '102' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Filsafat"}]'::jsonb,
            '[{"pdf_file":"Kelas 100-109.pdf","pdf_page":1,"raw_title":"102.5 Direktori Filsafat"}]'::jsonb,
            1,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '107.2'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '107.2',
            'Riset Penelitian Filsafat',
            NULL,
            '107.2 Riset Penelitian Filsafat',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '107' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Filsafat"},{"type":"note","text":"Eksperimen filsafat masuk ke kelas ini."}]'::jsonb,
            '[{"pdf_file":"Kelas 100-109.pdf","pdf_page":2,"raw_title":"107.2 Riset Penelitian Filsafat"}]'::jsonb,
            2,
            'Eksperimen filsafat masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '109.2'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '109.2',
            'Kumpulan Biografi Filsafat',
            NULL,
            '109.2 Kumpulan Biografi Filsafat',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '109' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Filsafat"},{"type":"exclusion_note","text":"Jangan digunakan untuk biografi filsuf secara individu masing-masing filsafat; kelaskan di 180 - 190 atau nomor opsional mulai 921."}]'::jsonb,
            '[{"pdf_file":"Kelas 100-109.pdf","pdf_page":2,"raw_title":"109.2 Kumpulan Biografi Filsafat"}]'::jsonb,
            2,
            'Jangan digunakan untuk biografi filsuf secara individu masing-masing filsafat; kelaskan di 180 - 190 atau nomor opsional mulai 921.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '111'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '111',
            'Ontologi',
            NULL,
            '111 Ontologi',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '110' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Metafisika"},{"type":"note","text":"Realitas, kenyataan masuk ke kelas ini."}]'::jsonb,
            '[{"pdf_file":"Kelas 110-119.pdf","pdf_page":1,"raw_title":"111 Ontologi"}]'::jsonb,
            1,
            'Realitas, kenyataan masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '112'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '112',
            'Tidak digunakan',
            NULL,
            '112 Tidak digunakan',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '110' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'deprecated',
            'pending',
            TRUE,
            FALSE,
            '[{"type":"group_header","text":"Metafisika"},{"type":"note","text":"Kosmologi"}]'::jsonb,
            '[{"pdf_file":"Kelas 110-119.pdf","pdf_page":2,"raw_title":"112 Tidak digunakan"}]'::jsonb,
            2,
            'Kosmologi'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '113'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '113',
            'Kosmologi, Filsafat Alam',
            NULL,
            '113 Kosmologi, Filsafat Alam',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '110' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Metafisika"},{"type":"note","text":"Kosmologi: ilmu yang mempelajari struktur dan sejarah alam semesta berskala besar."}]'::jsonb,
            '[{"pdf_file":"Kelas 110-119.pdf","pdf_page":2,"raw_title":"113 Kosmologi, Filsafat Alam"}]'::jsonb,
            2,
            'Kosmologi: ilmu yang mempelajari struktur dan sejarah alam semesta berskala besar.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '114'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '114',
            'Ruang',
            NULL,
            '114 Ruang',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '110' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Metafisika"},{"type":"note","text":"Hubungan antara ruang dan materi masuk ke kelas ini."},{"type":"exclusion_note","text":"Jangan digunakan untuk materi; kelaskan di 117."}]'::jsonb,
            '[{"pdf_file":"Kelas 110-119.pdf","pdf_page":2,"raw_title":"114 Ruang"}]'::jsonb,
            2,
            'Hubungan antara ruang dan materi masuk ke kelas ini.
Jangan digunakan untuk materi; kelaskan di 117.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '115'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '115',
            'Waktu',
            NULL,
            '115 Waktu',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '110' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Metafisika"},{"type":"note","text":"Keabadian, hubungan antara waktu dan gerak masuk ke kelas ini."}]'::jsonb,
            '[{"pdf_file":"Kelas 110-119.pdf","pdf_page":2,"raw_title":"115 Waktu"}]'::jsonb,
            2,
            'Keabadian, hubungan antara waktu dan gerak masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '116'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '116',
            'Perubahan, Filsafat Perubahan',
            NULL,
            '116 Perubahan, Filsafat Perubahan',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '110' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Metafisika"}]'::jsonb,
            '[{"pdf_file":"Kelas 110-119.pdf","pdf_page":2,"raw_title":"116 Perubahan, Filsafat Perubahan"}]'::jsonb,
            2,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '117'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '117',
            'Struktur Metafisika',
            NULL,
            '117 Struktur Metafisika',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '110' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Metafisika"},{"type":"note","text":"Materi, benda, bentuk, aturan, teori chaos masuk ke kelas ini."},{"type":"note","text":"Begitu juga kesetiaan."},{"type":"exclusion_note","text":"Jangan digunakan untuk hubungan antara ruang dan materi; kelaskan di 114."}]'::jsonb,
            '[{"pdf_file":"Kelas 110-119.pdf","pdf_page":3,"raw_title":"117 Struktur Metafisika"}]'::jsonb,
            3,
            'Materi, benda, bentuk, aturan, teori chaos masuk ke kelas ini.
Begitu juga kesetiaan.
Jangan digunakan untuk hubungan antara ruang dan materi; kelaskan di 114.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '118'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '118',
            'Kekuatan dan Energi Metafisika',
            NULL,
            '118 Kekuatan dan Energi Metafisika',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '110' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Metafisika"}]'::jsonb,
            '[{"pdf_file":"Kelas 110-119.pdf","pdf_page":3,"raw_title":"118 Kekuatan dan Energi Metafisika"}]'::jsonb,
            3,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '119'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '119',
            'Bilangan dan Kuantitas Metafisika',
            NULL,
            '119 Bilangan dan Kuantitas Metafisika',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '110' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Metafisika"}]'::jsonb,
            '[{"pdf_file":"Kelas 110-119.pdf","pdf_page":3,"raw_title":"119 Bilangan dan Kuantitas Metafisika"}]'::jsonb,
            3,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '121.2'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '121.2',
            'Teori Kemungkinan dan Teori Keterbatasan',
            NULL,
            '121.2 Teori Kemungkinan dan Teori Keterbatasan',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '121' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Epistemologi"}]'::jsonb,
            '[{"pdf_file":"Kelas 120-129.pdf","pdf_page":1,"raw_title":"121.2 Teori Kemungkinan dan Teori Keterbatasan"}]'::jsonb,
            1,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '121.3'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '121.3',
            'Asal-usul Pengetahuan, Sumber Pengetahuan',
            NULL,
            '121.3 Asal-usul Pengetahuan, Sumber Pengetahuan',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '121' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Epistemologi"},{"type":"note","text":"Makna pengetahuan, inti sari pengetahuan masuk ke kelas ini."}]'::jsonb,
            '[{"pdf_file":"Kelas 120-129.pdf","pdf_page":1,"raw_title":"121.3 Asal-usul Pengetahuan, Sumber Pengetahuan"}]'::jsonb,
            1,
            'Makna pengetahuan, inti sari pengetahuan masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '121.4'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '121.4',
            'Struktur Pengetahuan',
            NULL,
            '121.4 Struktur Pengetahuan',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '121' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Epistemologi"},{"type":"note","text":"Konsep pengetahuan, ide pengetahuan masuk ke kelas ini."}]'::jsonb,
            '[{"pdf_file":"Kelas 120-129.pdf","pdf_page":1,"raw_title":"121.4 Struktur Pengetahuan"}]'::jsonb,
            1,
            'Konsep pengetahuan, ide pengetahuan masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '121.5'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '121.5',
            'Keraguan dan Penyangkalan',
            NULL,
            '121.5 Keraguan dan Penyangkalan',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '121' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Epistemologi"}]'::jsonb,
            '[{"pdf_file":"Kelas 120-129.pdf","pdf_page":1,"raw_title":"121.5 Keraguan dan Penyangkalan"}]'::jsonb,
            1,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '121.6'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '121.6',
            'Penyelidikan terhadap Alam, Pertanyaan terhadap Alam',
            NULL,
            '121.6 Penyelidikan terhadap Alam, Pertanyaan terhadap Alam',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '121' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Epistemologi"}]'::jsonb,
            '[{"pdf_file":"Kelas 120-129.pdf","pdf_page":2,"raw_title":"121.6 Penyelidikan terhadap Alam, Pertanyaan terhadap Alam"}]'::jsonb,
            2,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '121.7'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '121.7',
            'Kepercayaan',
            NULL,
            '121.7 Kepercayaan',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '121' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Epistemologi"}]'::jsonb,
            '[{"pdf_file":"Kelas 120-129.pdf","pdf_page":2,"raw_title":"121.7 Kepercayaan"}]'::jsonb,
            2,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '121.8'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '121.8',
            'Aksiologi',
            NULL,
            '121.8 Aksiologi',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '121' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Epistemologi"},{"type":"note","text":"Teori tentang nilai masuk ke kelas ini."},{"type":"note","text":"Hubungan Sebab Akibat"}]'::jsonb,
            '[{"pdf_file":"Kelas 120-129.pdf","pdf_page":2,"raw_title":"121.8 Aksiologi"}]'::jsonb,
            2,
            'Teori tentang nilai masuk ke kelas ini.
Hubungan Sebab Akibat'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '123.3'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '123.3',
            'Kesempatan',
            NULL,
            '123.3 Kesempatan',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '123' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Epistemologi"}]'::jsonb,
            '[{"pdf_file":"Kelas 120-129.pdf","pdf_page":2,"raw_title":"123.3 Kesempatan"}]'::jsonb,
            2,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '123.5'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '123.5',
            'Kebebasan',
            NULL,
            '123.5 Kebebasan',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '123' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Epistemologi"}]'::jsonb,
            '[{"pdf_file":"Kelas 120-129.pdf","pdf_page":2,"raw_title":"123.5 Kebebasan"}]'::jsonb,
            2,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '123.7'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '123.7',
            'Kebutuhan Hidup',
            NULL,
            '123.7 Kebutuhan Hidup',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '123' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Epistemologi"},{"type":"note","text":"Teleologi"}]'::jsonb,
            '[{"pdf_file":"Kelas 120-129.pdf","pdf_page":3,"raw_title":"123.7 Kebutuhan Hidup"}]'::jsonb,
            3,
            'Teleologi'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '128.1'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '128.1',
            'Jiwa Manusia',
            NULL,
            '128.1 Jiwa Manusia',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '128' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Epistemologi"}]'::jsonb,
            '[{"pdf_file":"Kelas 120-129.pdf","pdf_page":3,"raw_title":"128.1 Jiwa Manusia"}]'::jsonb,
            3,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '128.2'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '128.2',
            'Pikiran Manusia',
            NULL,
            '128.2 Pikiran Manusia',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '128' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Epistemologi"},{"type":"note","text":"Akal manusia masuk ke kelas ini."}]'::jsonb,
            '[{"pdf_file":"Kelas 120-129.pdf","pdf_page":3,"raw_title":"128.2 Pikiran Manusia"}]'::jsonb,
            3,
            'Akal manusia masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '128.5'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '128.5',
            'Kematian',
            NULL,
            '128.5 Kematian',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '128' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Epistemologi"}]'::jsonb,
            '[{"pdf_file":"Kelas 120-129.pdf","pdf_page":4,"raw_title":"128.5 Kematian"}]'::jsonb,
            4,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '128.33'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '128.33',
            'Nalar dan Rasionalitas',
            NULL,
            '128.33 Nalar dan Rasionalitas',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '128' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Epistemologi"},{"type":"note","text":"Penalaran masuk ke kelas ini."}]'::jsonb,
            '[{"pdf_file":"Kelas 120-129.pdf","pdf_page":4,"raw_title":"128.33 Nalar dan Rasionalitas"}]'::jsonb,
            4,
            'Penalaran masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '128.37'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '128.37',
            'Emosi Manusia',
            NULL,
            '128.37 Emosi Manusia',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '128' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Epistemologi"}]'::jsonb,
            '[{"pdf_file":"Kelas 120-129.pdf","pdf_page":4,"raw_title":"128.37 Emosi Manusia"}]'::jsonb,
            4,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '128.46'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '128.46',
            'Cinta',
            NULL,
            '128.46 Cinta',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '128' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Epistemologi"}]'::jsonb,
            '[{"pdf_file":"Kelas 120-129.pdf","pdf_page":4,"raw_title":"128.46 Cinta"}]'::jsonb,
            4,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '130.1'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '130.1',
            'Filsafat dan Teori Parapsikologi dan Okultisme',
            NULL,
            '130.1 Filsafat dan Teori Parapsikologi dan Okultisme',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '130' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Parapsikologi dan Okultisme"},{"type":"note","text":"Filsafat dan teori fenomena paranormal masuk ke kelas ini."}]'::jsonb,
            '[{"pdf_file":"Kelas 130-139.pdf","pdf_page":1,"raw_title":"130.1 Filsafat dan Teori Parapsikologi dan Okultisme"}]'::jsonb,
            1,
            'Filsafat dan teori fenomena paranormal masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '130.1 - 130.9'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '130.1 - 130.9',
            'Subdivisi Standar dari Parapsikologi dan Okultisme',
            NULL,
            '130.1 - 130.9 Subdivisi Standar dari Parapsikologi dan Okultisme',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '130' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'number_range',
            'pending_human_verification',
            'pending',
            TRUE,
            FALSE,
            '[{"type":"group_header","text":"Parapsikologi dan Okultisme"}]'::jsonb,
            '[{"pdf_file":"Kelas 130-139.pdf","pdf_page":1,"raw_title":"130.1 - 130.9 Subdivisi Standar dari Parapsikologi dan Okultisme"}]'::jsonb,
            1,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '130.3'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '130.3',
            'Kamus Parapsikologi dan Okultisme, Ensiklopedia Parapsikologi dan Okultisme, Konkordans Parapsikologi dan',
            NULL,
            '130.3 Kamus Parapsikologi dan Okultisme, Ensiklopedia Parapsikologi dan Okultisme, Konkordans Parapsikologi dan',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '130' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Parapsikologi dan Okultisme"},{"type":"note","text":"Okultisme"},{"type":"note","text":"Kamus fenomena paranormal, ensiklopedia fenomena paranormal, konkordans fenomena paranormal masuk ke kelas ini."}]'::jsonb,
            '[{"pdf_file":"Kelas 130-139.pdf","pdf_page":1,"raw_title":"130.3 Kamus Parapsikologi dan Okultisme, Ensiklopedia Parapsikologi dan Okultisme, Konkordans Parapsikologi dan"}]'::jsonb,
            1,
            'Okultisme
Kamus fenomena paranormal, ensiklopedia fenomena paranormal, konkordans fenomena paranormal masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '130.5'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '130.5',
            'Terbitan Berseri Parapsikologi dan Okultisme, Terbitan Berkala Parapsikologi dan Okultisme',
            NULL,
            '130.5 Terbitan Berseri Parapsikologi dan Okultisme, Terbitan Berkala Parapsikologi dan Okultisme',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '130' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Parapsikologi dan Okultisme"},{"type":"note","text":"Majalah fenomena paranormal, jurnal fenomena paranormal, buletin fenomena paranormal masuk ke kelas ini."}]'::jsonb,
            '[{"pdf_file":"Kelas 130-139.pdf","pdf_page":1,"raw_title":"130.5 Terbitan Berseri Parapsikologi dan Okultisme, Terbitan Berkala Parapsikologi dan Okultisme"}]'::jsonb,
            1,
            'Majalah fenomena paranormal, jurnal fenomena paranormal, buletin fenomena paranormal masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '130.6'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '130.6',
            'Organisasi dan Manajemen Parapsikologi dan Okultisme',
            NULL,
            '130.6 Organisasi dan Manajemen Parapsikologi dan Okultisme',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '130' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Parapsikologi dan Okultisme"},{"type":"note","text":"Organisasi dan manajemen fenomena paranormal masuk ke kelas ini."}]'::jsonb,
            '[{"pdf_file":"Kelas 130-139.pdf","pdf_page":1,"raw_title":"130.6 Organisasi dan Manajemen Parapsikologi dan Okultisme"}]'::jsonb,
            1,
            'Organisasi dan manajemen fenomena paranormal masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '130.7'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '130.7',
            'Pendidikan Parapsikologi dan Okultisme, Pelatihan Parapsikologi dan Okultisme',
            NULL,
            '130.7 Pendidikan Parapsikologi dan Okultisme, Pelatihan Parapsikologi dan Okultisme',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '130' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Parapsikologi dan Okultisme"},{"type":"note","text":"Pendidikan fenomena paranormal, pelatihan fenomena paranormal masuk ke kelas ini."}]'::jsonb,
            '[{"pdf_file":"Kelas 130-139.pdf","pdf_page":1,"raw_title":"130.7 Pendidikan Parapsikologi dan Okultisme, Pelatihan Parapsikologi dan Okultisme"}]'::jsonb,
            1,
            'Pendidikan fenomena paranormal, pelatihan fenomena paranormal masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '130.9'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '130.9',
            'Sejarah Parapsikologi dan Okultisme, Lokasi Geografis Tertentu Parapsikologi dan Okultisme',
            NULL,
            '130.9 Sejarah Parapsikologi dan Okultisme, Lokasi Geografis Tertentu Parapsikologi dan Okultisme',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '130' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Parapsikologi dan Okultisme"},{"type":"note","text":"Sejarah fenomena paranormal, lokasi geografis tertentu fenomena paranormal masuk ke kelas ini."},{"type":"note","text":"Tambahkan notasi dari Tabel 2 atau Tabel 2 Perluasan Wilayah Indonesia apabila diperlukan."},{"type":"example","text":"Contoh: parapsikologi dan okultisme di Indonesia 130.9598, sejarah fenomena paranormal di indonesia 130.9598."}]'::jsonb,
            '[{"pdf_file":"Kelas 130-139.pdf","pdf_page":2,"raw_title":"130.9 Sejarah Parapsikologi dan Okultisme, Lokasi Geografis Tertentu Parapsikologi dan Okultisme"}]'::jsonb,
            2,
            'Sejarah fenomena paranormal, lokasi geografis tertentu fenomena paranormal masuk ke kelas ini.
Tambahkan notasi dari Tabel 2 atau Tabel 2 Perluasan Wilayah Indonesia apabila diperlukan.
Contoh: parapsikologi dan okultisme di Indonesia 130.9598, sejarah fenomena paranormal di indonesia 130.9598.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '131'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '131',
            'Parapsikologi dan Metode Ilmu Gaib untuk Mencapai Tujuan, Kebahagiaan dan Kesuksesan',
            NULL,
            '131 Parapsikologi dan Metode Ilmu Gaib untuk Mencapai Tujuan, Kebahagiaan dan Kesuksesan',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '130' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Parapsikologi dan Okultisme"},{"type":"note","text":"Karya interdisipliner tentang teknik parapsikologi dan teknik ilmu gaib masuk ke kelas ini."}]'::jsonb,
            '[{"pdf_file":"Kelas 130-139.pdf","pdf_page":2,"raw_title":"131 Parapsikologi dan Metode Ilmu Gaib untuk Mencapai Tujuan, Kebahagiaan dan Kesuksesan"}]'::jsonb,
            2,
            'Karya interdisipliner tentang teknik parapsikologi dan teknik ilmu gaib masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '132'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '132',
            'Tidak Digunakan',
            NULL,
            '132 Tidak Digunakan',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '130' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'deprecated',
            'pending',
            TRUE,
            FALSE,
            '[{"type":"group_header","text":"Parapsikologi dan Okultisme"},{"type":"note","text":"Topik Tertentu tentang Parapsikologi dan Ilmu Gaib"}]'::jsonb,
            '[{"pdf_file":"Kelas 130-139.pdf","pdf_page":2,"raw_title":"132 Tidak Digunakan"}]'::jsonb,
            2,
            'Topik Tertentu tentang Parapsikologi dan Ilmu Gaib'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '133'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '133',
            'Topik Tertentu tentang Parapsikologi dan Ilmu Gaib',
            NULL,
            '133 Topik Tertentu tentang Parapsikologi dan Ilmu Gaib',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '130' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Parapsikologi dan Okultisme"},{"type":"note","text":"Klenik, dunia gaib masuk ke kelas ini."}]'::jsonb,
            '[{"pdf_file":"Kelas 130-139.pdf","pdf_page":2,"raw_title":"133 Topik Tertentu tentang Parapsikologi dan Ilmu Gaib"}]'::jsonb,
            2,
            'Klenik, dunia gaib masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '134'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '134',
            'Tidak Digunakan',
            NULL,
            '134 Tidak Digunakan',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '130' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'deprecated',
            'pending',
            TRUE,
            FALSE,
            '[{"type":"group_header","text":"Parapsikologi dan Okultisme"}]'::jsonb,
            '[{"pdf_file":"Kelas 130-139.pdf","pdf_page":6,"raw_title":"134 Tidak Digunakan"}]'::jsonb,
            6,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '135'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '135',
            'Mimpi dan Misteri',
            NULL,
            '135 Mimpi dan Misteri',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '130' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Parapsikologi dan Okultisme"},{"type":"exclusion_note","text":"Jangan digunakan untuk karya interdisipliner tentang mimpi; kelaskan di 154.63."}]'::jsonb,
            '[{"pdf_file":"Kelas 130-139.pdf","pdf_page":6,"raw_title":"135 Mimpi dan Misteri"}]'::jsonb,
            6,
            'Jangan digunakan untuk karya interdisipliner tentang mimpi; kelaskan di 154.63.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '136'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '136',
            'Tidak Digunakan',
            NULL,
            '136 Tidak Digunakan',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '130' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'deprecated',
            'pending',
            TRUE,
            FALSE,
            '[{"type":"group_header","text":"Parapsikologi dan Okultisme"}]'::jsonb,
            '[{"pdf_file":"Kelas 130-139.pdf","pdf_page":6,"raw_title":"136 Tidak Digunakan"}]'::jsonb,
            6,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '137'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '137',
            'Grafologi Peramalan',
            NULL,
            '137 Grafologi Peramalan',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '130' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Parapsikologi dan Okultisme"},{"type":"note","text":"Grafologi: ilmu tentang hubungan watak dengan tulisan tangan."}]'::jsonb,
            '[{"pdf_file":"Kelas 130-139.pdf","pdf_page":6,"raw_title":"137 Grafologi Peramalan"}]'::jsonb,
            6,
            'Grafologi: ilmu tentang hubungan watak dengan tulisan tangan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '138'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '138',
            'Fisiognomi',
            NULL,
            '138 Fisiognomi',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '130' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Parapsikologi dan Okultisme"},{"type":"note","text":"Fisiognomi: penentuan watak berdasarkan analisis bentuk fisik tubuh."}]'::jsonb,
            '[{"pdf_file":"Kelas 130-139.pdf","pdf_page":6,"raw_title":"138 Fisiognomi"}]'::jsonb,
            6,
            'Fisiognomi: penentuan watak berdasarkan analisis bentuk fisik tubuh.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '139'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '139',
            'Frenologi',
            NULL,
            '139 Frenologi',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '130' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Parapsikologi dan Okultisme"}]'::jsonb,
            '[{"pdf_file":"Kelas 130-139.pdf","pdf_page":6,"raw_title":"139 Frenologi"}]'::jsonb,
            6,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '111.1'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '111.1',
            'Eksistensi, Esensi, Substansi, Kebetulan',
            NULL,
            '111.1 Eksistensi, Esensi, Substansi, Kebetulan',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '111' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Metafisika"},{"type":"note","text":"Hakekat masuk ke kelas ini."}]'::jsonb,
            '[{"pdf_file":"Kelas 110-119.pdf","pdf_page":1,"raw_title":"111.1 Eksistensi, Esensi, Substansi, Kebetulan"}]'::jsonb,
            1,
            'Hakekat masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '111.2'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '111.2',
            'Universal',
            NULL,
            '111.2 Universal',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '111' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Metafisika"},{"type":"note","text":"Universalitas masuk ke kelas ini."}]'::jsonb,
            '[{"pdf_file":"Kelas 110-119.pdf","pdf_page":1,"raw_title":"111.2 Universal"}]'::jsonb,
            1,
            'Universalitas masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '111.5'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '111.5',
            'Ketiadaan, Tiada, Tidak Ada',
            NULL,
            '111.5 Ketiadaan, Tiada, Tidak Ada',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '111' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Metafisika"}]'::jsonb,
            '[{"pdf_file":"Kelas 110-119.pdf","pdf_page":1,"raw_title":"111.5 Ketiadaan, Tiada, Tidak Ada"}]'::jsonb,
            1,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '111.6'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '111.6',
            'Terbatas dan Tak Terbatas',
            NULL,
            '111.6 Terbatas dan Tak Terbatas',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '111' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Metafisika"},{"type":"note","text":"Absolutisme masuk ke kelas ini."}]'::jsonb,
            '[{"pdf_file":"Kelas 110-119.pdf","pdf_page":1,"raw_title":"111.6 Terbatas dan Tak Terbatas"}]'::jsonb,
            1,
            'Absolutisme masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '111.8'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '111.8',
            'Keadaan, Ada',
            NULL,
            '111.8 Keadaan, Ada',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '111' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Metafisika"}]'::jsonb,
            '[{"pdf_file":"Kelas 110-119.pdf","pdf_page":2,"raw_title":"111.8 Keadaan, Ada"}]'::jsonb,
            2,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '113.8'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '113.8',
            'Filsafat Kehidupan',
            NULL,
            '113.8 Filsafat Kehidupan',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '113' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Metafisika"}]'::jsonb,
            '[{"pdf_file":"Kelas 110-119.pdf","pdf_page":2,"raw_title":"113.8 Filsafat Kehidupan"}]'::jsonb,
            2,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '121.34'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '121.34',
            'Persepsi',
            NULL,
            '121.34 Persepsi',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '121.3' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Epistemologi"},{"type":"note","text":"Persepsi pengetahuan masuk ke kelas ini."}]'::jsonb,
            '[{"pdf_file":"Kelas 120-129.pdf","pdf_page":1,"raw_title":"121.34 Persepsi"}]'::jsonb,
            1,
            'Persepsi pengetahuan masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '121.35'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '121.35',
            'Sensasi',
            NULL,
            '121.35 Sensasi',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '121.3' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Epistemologi"},{"type":"note","text":"Sensasi pengetahuan masuk ke kelas ini."}]'::jsonb,
            '[{"pdf_file":"Kelas 120-129.pdf","pdf_page":1,"raw_title":"121.35 Sensasi"}]'::jsonb,
            1,
            'Sensasi pengetahuan masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '121.63'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '121.63',
            'Kepastian dan Kemungkinan',
            NULL,
            '121.63 Kepastian dan Kemungkinan',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '121.6' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Epistemologi"}]'::jsonb,
            '[{"pdf_file":"Kelas 120-129.pdf","pdf_page":2,"raw_title":"121.63 Kepastian dan Kemungkinan"}]'::jsonb,
            2,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '121.65'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '121.65',
            'Bukti dan Kriteria',
            NULL,
            '121.65 Bukti dan Kriteria',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '121.6' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Epistemologi"},{"type":"note","text":"Pembuktian masuk ke kelas ini."}]'::jsonb,
            '[{"pdf_file":"Kelas 120-129.pdf","pdf_page":2,"raw_title":"121.65 Bukti dan Kriteria"}]'::jsonb,
            2,
            'Pembuktian masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '121.68'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '121.68',
            'Arti, Interpretasi, Hermeneutika',
            NULL,
            '121.68 Arti, Interpretasi, Hermeneutika',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '121.6' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Epistemologi"},{"type":"note","text":"Maksud, penafsiran masuk ke kelas ini."},{"type":"note","text":"Karya interdisipliner tentang filsafat bahasa masuk ke kelas ini."}]'::jsonb,
            '[{"pdf_file":"Kelas 120-129.pdf","pdf_page":2,"raw_title":"121.68 Arti, Interpretasi, Hermeneutika"}]'::jsonb,
            2,
            'Maksud, penafsiran masuk ke kelas ini.
Karya interdisipliner tentang filsafat bahasa masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '130.72'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '130.72',
            'Riset Penelitian Parapsikologi dan Okultisme',
            NULL,
            '130.72 Riset Penelitian Parapsikologi dan Okultisme',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '130.7' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Parapsikologi dan Okultisme"},{"type":"note","text":"Eksperimen fenomena paranormal masuk ke kelas ini."}]'::jsonb,
            '[{"pdf_file":"Kelas 130-139.pdf","pdf_page":2,"raw_title":"130.72 Riset Penelitian Parapsikologi dan Okultisme"}]'::jsonb,
            2,
            'Eksperimen fenomena paranormal masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '133.1'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '133.1',
            'Hantu, Setan, Peri',
            NULL,
            '133.1 Hantu, Setan, Peri',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '133' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Parapsikologi dan Okultisme"},{"type":"note","text":"Penampakan masuk ke kelas ini."}]'::jsonb,
            '[{"pdf_file":"Kelas 130-139.pdf","pdf_page":2,"raw_title":"133.1 Hantu, Setan, Peri"}]'::jsonb,
            2,
            'Penampakan masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '133.2'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '133.2',
            'Topik Tertentu tentang Aspek Parapsikologi dan Aspek Ilmu Gaib',
            NULL,
            '133.2 Topik Tertentu tentang Aspek Parapsikologi dan Aspek Ilmu Gaib',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '133' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Parapsikologi dan Okultisme"}]'::jsonb,
            '[{"pdf_file":"Kelas 130-139.pdf","pdf_page":3,"raw_title":"133.2 Topik Tertentu tentang Aspek Parapsikologi dan Aspek Ilmu Gaib"}]'::jsonb,
            3,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '133.3'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '133.3',
            'Seni Kepercayaan Kepada Tahayul',
            NULL,
            '133.3 Seni Kepercayaan Kepada Tahayul',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '133' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Parapsikologi dan Okultisme"},{"type":"note","text":"Ilmu nujum, ramalan dengan tulang, ramalan dengan dadu, ramalan dengan pendulum masuk ke kelas ini."}]'::jsonb,
            '[{"pdf_file":"Kelas 130-139.pdf","pdf_page":3,"raw_title":"133.3 Seni Kepercayaan Kepada Tahayul"}]'::jsonb,
            3,
            'Ilmu nujum, ramalan dengan tulang, ramalan dengan dadu, ramalan dengan pendulum masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '133.4'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '133.4',
            'Demonologi',
            NULL,
            '133.4 Demonologi',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '133' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Parapsikologi dan Okultisme"},{"type":"note","text":"Perdukunan masuk ke kelas ini."}]'::jsonb,
            '[{"pdf_file":"Kelas 130-139.pdf","pdf_page":4,"raw_title":"133.4 Demonologi"}]'::jsonb,
            4,
            'Perdukunan masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '133.5'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '133.5',
            'Astrologi, Ilmu Perbintangan',
            NULL,
            '133.5 Astrologi, Ilmu Perbintangan',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '133' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Parapsikologi dan Okultisme"},{"type":"note","text":"Shio, primbon masuk ke kelas ini."}]'::jsonb,
            '[{"pdf_file":"Kelas 130-139.pdf","pdf_page":4,"raw_title":"133.5 Astrologi, Ilmu Perbintangan"}]'::jsonb,
            4,
            'Shio, primbon masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '133.6'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '133.6',
            'Palmistri, Ilmu Ramalan Tangan',
            NULL,
            '133.6 Palmistri, Ilmu Ramalan Tangan',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '133' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Parapsikologi dan Okultisme"},{"type":"note","text":"Rajah masuk ke kelas ini."}]'::jsonb,
            '[{"pdf_file":"Kelas 130-139.pdf","pdf_page":5,"raw_title":"133.6 Palmistri, Ilmu Ramalan Tangan"}]'::jsonb,
            5,
            'Rajah masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '133.8'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '133.8',
            'Fenomena Fisik, Fenomena Batiniyah, Cenayang',
            NULL,
            '133.8 Fenomena Fisik, Fenomena Batiniyah, Cenayang',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '133' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Parapsikologi dan Okultisme"},{"type":"note","text":"Membaca pikiran orang masuk ke kelas ini."}]'::jsonb,
            '[{"pdf_file":"Kelas 130-139.pdf","pdf_page":5,"raw_title":"133.8 Fenomena Fisik, Fenomena Batiniyah, Cenayang"}]'::jsonb,
            5,
            'Membaca pikiran orang masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '133.9'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '133.9',
            'Spiritualisme, Roh',
            NULL,
            '133.9 Spiritualisme, Roh',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '133' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Parapsikologi dan Okultisme"},{"type":"note","text":"Spiritualisme yang berhubungan dengan roh halus masuk ke kelas ini."}]'::jsonb,
            '[{"pdf_file":"Kelas 130-139.pdf","pdf_page":5,"raw_title":"133.9 Spiritualisme, Roh"}]'::jsonb,
            5,
            'Spiritualisme yang berhubungan dengan roh halus masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '135.3'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '135.3',
            'Mimpi Buku Tafsir Mimpi',
            NULL,
            '135.3 Mimpi Buku Tafsir Mimpi',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '135' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Parapsikologi dan Okultisme"}]'::jsonb,
            '[{"pdf_file":"Kelas 130-139.pdf","pdf_page":6,"raw_title":"135.3 Mimpi Buku Tafsir Mimpi"}]'::jsonb,
            6,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '135.43'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '135.43',
            'Rosikrusianisme',
            NULL,
            '135.43 Rosikrusianisme',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '135' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Parapsikologi dan Okultisme"}]'::jsonb,
            '[{"pdf_file":"Kelas 130-139.pdf","pdf_page":6,"raw_title":"135.43 Rosikrusianisme"}]'::jsonb,
            6,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '135.45'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '135.45',
            'Hermetisme',
            NULL,
            '135.45 Hermetisme',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '135' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Parapsikologi dan Okultisme"}]'::jsonb,
            '[{"pdf_file":"Kelas 130-139.pdf","pdf_page":6,"raw_title":"135.45 Hermetisme"}]'::jsonb,
            6,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '135.47'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '135.47',
            'Kabala',
            NULL,
            '135.47 Kabala',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '135' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Parapsikologi dan Okultisme"}]'::jsonb,
            '[{"pdf_file":"Kelas 130-139.pdf","pdf_page":6,"raw_title":"135.47 Kabala"}]'::jsonb,
            6,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '111.82'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '111.82',
            'Kesatuan, Persatuan',
            NULL,
            '111.82 Kesatuan, Persatuan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '111.8' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Metafisika"},{"type":"note","text":"Identitas, sebagian atau keseluruhan hubungan masuk ke kelas ini."}]'::jsonb,
            '[{"pdf_file":"Kelas 110-119.pdf","pdf_page":2,"raw_title":"111.82 Kesatuan, Persatuan"}]'::jsonb,
            2,
            'Identitas, sebagian atau keseluruhan hubungan masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '111.84'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '111.84',
            'Kebaikan dan Kejahatan, Kebajikan dan Kebatilan',
            NULL,
            '111.84 Kebaikan dan Kejahatan, Kebajikan dan Kebatilan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '111.8' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Metafisika"},{"type":"note","text":"Kebaikan dan keburukan, baik dan buruk masuk ke kelas ini."}]'::jsonb,
            '[{"pdf_file":"Kelas 110-119.pdf","pdf_page":2,"raw_title":"111.84 Kebaikan dan Kejahatan, Kebajikan dan Kebatilan"}]'::jsonb,
            2,
            'Kebaikan dan keburukan, baik dan buruk masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '111.85'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '111.85',
            'Estetika',
            NULL,
            '111.85 Estetika',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '111.8' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Metafisika"}]'::jsonb,
            '[{"pdf_file":"Kelas 110-119.pdf","pdf_page":2,"raw_title":"111.85 Estetika"}]'::jsonb,
            2,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '121.686'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '121.686',
            'Filosofi Hermeneutika',
            NULL,
            '121.686 Filosofi Hermeneutika',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '121.68' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Epistemologi"}]'::jsonb,
            '[{"pdf_file":"Kelas 120-129.pdf","pdf_page":2,"raw_title":"121.686 Filosofi Hermeneutika"}]'::jsonb,
            2,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '133.12'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '133.12',
            'Tempat Berhantu',
            NULL,
            '133.12 Tempat Berhantu',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '133.1' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Parapsikologi dan Okultisme"},{"type":"note","text":"Tempat angker, tempat keramat, horor masuk ke kelas ini."}]'::jsonb,
            '[{"pdf_file":"Kelas 130-139.pdf","pdf_page":2,"raw_title":"133.12 Tempat Berhantu"}]'::jsonb,
            2,
            'Tempat angker, tempat keramat, horor masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '133.43'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '133.43',
            'Sihir dan Ilmu Sihir',
            NULL,
            '133.43 Sihir dan Ilmu Sihir',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '133.4' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Parapsikologi dan Okultisme"},{"type":"note","text":"Ilmu hitam, guna-guna, santet, teluh masuk ke kelas ini."}]'::jsonb,
            '[{"pdf_file":"Kelas 130-139.pdf","pdf_page":4,"raw_title":"133.43 Sihir dan Ilmu Sihir"}]'::jsonb,
            4,
            'Ilmu hitam, guna-guna, santet, teluh masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '133.44'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '133.44',
            'Kutukan, Jimat, Azimat, Talisman',
            NULL,
            '133.44 Kutukan, Jimat, Azimat, Talisman',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '133.4' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Parapsikologi dan Okultisme"},{"type":"note","text":"Benda-benda pusaka bertuah, benda terkutuk, maskot masuk ke kelas ini."},{"type":"example","text":"Contoh: keris."}]'::jsonb,
            '[{"pdf_file":"Kelas 130-139.pdf","pdf_page":4,"raw_title":"133.44 Kutukan, Jimat, Azimat, Talisman"}]'::jsonb,
            4,
            'Benda-benda pusaka bertuah, benda terkutuk, maskot masuk ke kelas ini.
Contoh: keris.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '133.52'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '133.52',
            'Tanda Zodiak',
            NULL,
            '133.52 Tanda Zodiak',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '133.5' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Parapsikologi dan Okultisme"}]'::jsonb,
            '[{"pdf_file":"Kelas 130-139.pdf","pdf_page":4,"raw_title":"133.52 Tanda Zodiak"}]'::jsonb,
            4,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '133.53'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '133.53',
            'Planet, Matahari, Bulan',
            NULL,
            '133.53 Planet, Matahari, Bulan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '133.5' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Parapsikologi dan Okultisme"},{"type":"exclusion_note","text":"Jangan digunakan untuk bulan ditinjau dari segi astronomi; kelaskan di 523.3."},{"type":"exclusion_note","text":"Jangan digunakan untuk planet ditinjau dari segi astronomi; kelaskan di 523.4."},{"type":"exclusion_note","text":"Jangan digunakan untuk matahari ditinjau dari segi astronomi; kelaskan di 523.7."}]'::jsonb,
            '[{"pdf_file":"Kelas 130-139.pdf","pdf_page":5,"raw_title":"133.53 Planet, Matahari, Bulan"}]'::jsonb,
            5,
            'Jangan digunakan untuk bulan ditinjau dari segi astronomi; kelaskan di 523.3.
Jangan digunakan untuk planet ditinjau dari segi astronomi; kelaskan di 523.4.
Jangan digunakan untuk matahari ditinjau dari segi astronomi; kelaskan di 523.7.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '133.54'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '133.54',
            'Horoskop',
            NULL,
            '133.54 Horoskop',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '133.5' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Parapsikologi dan Okultisme"},{"type":"note","text":"Ramalan bintang, ramalan perbintangan masuk ke kelas ini."}]'::jsonb,
            '[{"pdf_file":"Kelas 130-139.pdf","pdf_page":5,"raw_title":"133.54 Horoskop"}]'::jsonb,
            5,
            'Ramalan bintang, ramalan perbintangan masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '133.82'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '133.82',
            'Telepati',
            NULL,
            '133.82 Telepati',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '133.8' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Parapsikologi dan Okultisme"}]'::jsonb,
            '[{"pdf_file":"Kelas 130-139.pdf","pdf_page":5,"raw_title":"133.82 Telepati"}]'::jsonb,
            5,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '133.88'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '133.88',
            'Psikokinesis',
            NULL,
            '133.88 Psikokinesis',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '133.8' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Parapsikologi dan Okultisme"}]'::jsonb,
            '[{"pdf_file":"Kelas 130-139.pdf","pdf_page":5,"raw_title":"133.88 Psikokinesis"}]'::jsonb,
            5,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '133.89'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '133.89',
            'Hipnosis',
            NULL,
            '133.89 Hipnosis',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '133.8' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Parapsikologi dan Okultisme"}]'::jsonb,
            '[{"pdf_file":"Kelas 130-139.pdf","pdf_page":5,"raw_title":"133.89 Hipnosis"}]'::jsonb,
            5,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '133.93'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '133.93',
            'Komunikasi dengan Roh Halus',
            NULL,
            '133.93 Komunikasi dengan Roh Halus',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '133.9' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Parapsikologi dan Okultisme"}]'::jsonb,
            '[{"pdf_file":"Kelas 130-139.pdf","pdf_page":6,"raw_title":"133.93 Komunikasi dengan Roh Halus"}]'::jsonb,
            6,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '133.95'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '133.95',
            'Pengalaman di Luar Kewajaran',
            NULL,
            '133.95 Pengalaman di Luar Kewajaran',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '133.9' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Parapsikologi dan Okultisme"}]'::jsonb,
            '[{"pdf_file":"Kelas 130-139.pdf","pdf_page":6,"raw_title":"133.95 Pengalaman di Luar Kewajaran"}]'::jsonb,
            6,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '133.129'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '133.129',
            'Tempat-tempat Berhantu di Lokasi Tertentu',
            NULL,
            '133.129 Tempat-tempat Berhantu di Lokasi Tertentu',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '133.12' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Parapsikologi dan Okultisme"},{"type":"note","text":"Tambahkan pada nomor dasar 133.129 notasi 3 - 9 dari Tabel 2 ."},{"type":"example","text":"Contoh: menara setan di London 133.129421."}]'::jsonb,
            '[{"pdf_file":"Kelas 130-139.pdf","pdf_page":2,"raw_title":"133.129 Tempat-tempat Berhantu di Lokasi Tertentu"}]'::jsonb,
            2,
            'Tambahkan pada nomor dasar 133.129 notasi 3 - 9 dari Tabel 2 .
Contoh: menara setan di London 133.129421.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '133.142'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '133.142',
            'Poltergeis',
            NULL,
            '133.142 Poltergeis',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '133.1' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Parapsikologi dan Okultisme"},{"type":"note","text":"Poltergeist: studi dalam dunia paranormal yang membahas benda melayang tanpa diketahui sebabnya."}]'::jsonb,
            '[{"pdf_file":"Kelas 130-139.pdf","pdf_page":3,"raw_title":"133.142 Poltergeis"}]'::jsonb,
            3,
            'Poltergeist: studi dalam dunia paranormal yang membahas benda melayang tanpa diketahui sebabnya.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '133.322'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '133.322',
            'Ramalan dengan Bola Kristal, Ramalan dengan Batu',
            NULL,
            '133.322 Ramalan dengan Bola Kristal, Ramalan dengan Batu',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '133.3' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Parapsikologi dan Okultisme"}]'::jsonb,
            '[{"pdf_file":"Kelas 130-139.pdf","pdf_page":3,"raw_title":"133.322 Ramalan dengan Bola Kristal, Ramalan dengan Batu"}]'::jsonb,
            3,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '133.323'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '133.323',
            'Ramalan dengan Menggunakan Air',
            NULL,
            '133.323 Ramalan dengan Menggunakan Air',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '133.3' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Parapsikologi dan Okultisme"}]'::jsonb,
            '[{"pdf_file":"Kelas 130-139.pdf","pdf_page":3,"raw_title":"133.323 Ramalan dengan Menggunakan Air"}]'::jsonb,
            3,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '133.334'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '133.334',
            'Omen',
            NULL,
            '133.334 Omen',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '133.3' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Parapsikologi dan Okultisme"}]'::jsonb,
            '[{"pdf_file":"Kelas 130-139.pdf","pdf_page":4,"raw_title":"133.334 Omen"}]'::jsonb,
            4,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '133.335'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '133.335',
            'Numerologi',
            NULL,
            '133.335 Numerologi',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '133.3' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Parapsikologi dan Okultisme"}]'::jsonb,
            '[{"pdf_file":"Kelas 130-139.pdf","pdf_page":4,"raw_title":"133.335 Numerologi"}]'::jsonb,
            4,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '133.422'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '133.422',
            'Satanisme, Penyembah Setan',
            NULL,
            '133.422 Satanisme, Penyembah Setan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '133.4' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Parapsikologi dan Okultisme"}]'::jsonb,
            '[{"pdf_file":"Kelas 130-139.pdf","pdf_page":4,"raw_title":"133.422 Satanisme, Penyembah Setan"}]'::jsonb,
            4,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '133.892'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '133.892',
            'Aura',
            NULL,
            '133.892 Aura',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '133.89' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Parapsikologi dan Okultisme"},{"type":"note","text":"Cakra masuk ke kelas ini."}]'::jsonb,
            '[{"pdf_file":"Kelas 130-139.pdf","pdf_page":5,"raw_title":"133.892 Aura"}]'::jsonb,
            5,
            'Cakra masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '133.3092'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '133.3092',
            'Biografi Parapsikologis',
            NULL,
            '133.3092 Biografi Parapsikologis',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '133.3' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Parapsikologi dan Okultisme"},{"type":"note","text":"Biografi ahli nujum, biografi peramal masuk ke kelas ini."},{"type":"example","text":"Contoh: Nostradamus."}]'::jsonb,
            '[{"pdf_file":"Kelas 130-139.pdf","pdf_page":3,"raw_title":"133.3092 Biografi Parapsikologis"}]'::jsonb,
            3,
            'Biografi ahli nujum, biografi peramal masuk ke kelas ini.
Contoh: Nostradamus.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '133.3242'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '133.3242',
            'Ramalan dengan Menggunakan Kartu',
            NULL,
            '133.3242 Ramalan dengan Menggunakan Kartu',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '133.3' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Parapsikologi dan Okultisme"},{"type":"note","text":"Kartomansi masuk ke kelas ini."}]'::jsonb,
            '[{"pdf_file":"Kelas 130-139.pdf","pdf_page":3,"raw_title":"133.3242 Ramalan dengan Menggunakan Kartu"}]'::jsonb,
            3,
            'Kartomansi masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '133.3337'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '133.3337',
            'Feng Shui',
            NULL,
            '133.3337 Feng Shui',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '133.3' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Parapsikologi dan Okultisme"}]'::jsonb,
            '[{"pdf_file":"Kelas 130-139.pdf","pdf_page":3,"raw_title":"133.3337 Feng Shui"}]'::jsonb,
            3,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '133.3354'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '133.3354',
            'Ramalan dengan Menggunakan Angka-angka',
            NULL,
            '133.3354 Ramalan dengan Menggunakan Angka-angka',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '133.335' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Parapsikologi dan Okultisme"}]'::jsonb,
            '[{"pdf_file":"Kelas 130-139.pdf","pdf_page":4,"raw_title":"133.3354 Ramalan dengan Menggunakan Angka-angka"}]'::jsonb,
            4,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '133.3359'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '133.3359',
            'Ramalan dengan Menggunakan Hari Kelahiran',
            NULL,
            '133.3359 Ramalan dengan Menggunakan Hari Kelahiran',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '133.335' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Parapsikologi dan Okultisme"},{"type":"note","text":"Penghitungan hari baik, weton masuk ke kelas ini."}]'::jsonb,
            '[{"pdf_file":"Kelas 130-139.pdf","pdf_page":4,"raw_title":"133.3359 Ramalan dengan Menggunakan Hari Kelahiran"}]'::jsonb,
            4,
            'Penghitungan hari baik, weton masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '133.9092'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '133.9092',
            'Spiritualis',
            NULL,
            '133.9092 Spiritualis',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '133.9' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Parapsikologi dan Okultisme"}]'::jsonb,
            '[{"pdf_file":"Kelas 130-139.pdf","pdf_page":6,"raw_title":"133.9092 Spiritualis"}]'::jsonb,
            6,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '133.32424'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '133.32424',
            'Ramalan dengan Menggunakan Kartu Tarot',
            NULL,
            '133.32424 Ramalan dengan Menggunakan Kartu Tarot',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '133.3242' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Parapsikologi dan Okultisme"}]'::jsonb,
            '[{"pdf_file":"Kelas 130-139.pdf","pdf_page":3,"raw_title":"133.32424 Ramalan dengan Menggunakan Kartu Tarot"}]'::jsonb,
            3,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '133.43092'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '133.43092',
            'Tukang Sihir, Penyihir, Dukun, Pawang',
            NULL,
            '133.43092 Tukang Sihir, Penyihir, Dukun, Pawang',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '133.43' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Parapsikologi dan Okultisme"}]'::jsonb,
            '[{"pdf_file":"Kelas 130-139.pdf","pdf_page":4,"raw_title":"133.43092 Tukang Sihir, Penyihir, Dukun, Pawang"}]'::jsonb,
            4,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '133.129598'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '133.129598',
            'Tempat-tempat Berhantu di Indonesia',
            NULL,
            '133.129598 Tempat-tempat Berhantu di Indonesia',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '133.129' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Parapsikologi dan Okultisme"},{"type":"note","text":"Tempat-tempat angker di Indonesia, tempat-tempat keramat di Indonesia masuk ke kelas ini."},{"type":"note","text":"Tambahkan pada nomor dasar 133.129 notasi dari Tabel 2 Perluasan Wilayah Indonesia untuk lokasi yang lebih rinci."},{"type":"example","text":"Contoh: tempat angker di Ponorogo 133.1295982811."}]'::jsonb,
            '[{"pdf_file":"Kelas 130-139.pdf","pdf_page":3,"raw_title":"133.129598 Tempat-tempat Berhantu di Indonesia"}]'::jsonb,
            3,
            'Tempat-tempat angker di Indonesia, tempat-tempat keramat di Indonesia masuk ke kelas ini.
Tambahkan pada nomor dasar 133.129 notasi dari Tabel 2 Perluasan Wilayah Indonesia untuk lokasi yang lebih rinci.
Contoh: tempat angker di Ponorogo 133.1295982811.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    RAISE NOTICE 'Bagian 1 (DDC 100-139) BERHASIL DIIMPOR (Diunggah: %, Dilewati: %).', v_inserted_count, v_skipped_count;
END $$;
