-- ====================================================================
-- Maktabah Elektronik — DDC 333–335 (Ekonomi Lahan, Energi, Koperasi & Sosialisme) (Bagian 05 dari 16)
-- Total Entri: 73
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
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '333'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '333',
            'Ekonomi Pertanahan dan Ekonomi Energi',
            NULL,
            '333 Ekonomi Pertanahan dan Ekonomi Energi',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '330' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Ekonomi"},{"type":"note","text":"Tanah sebagai faktor produksi masuk ke kelas ini."},{"type":"exclusion_note","text":"Jangan digunakan untuk karya interdisipliner tentang energi; kelaskan di 333.79."},{"type":"exclusion_note","text":"Jangan digunakan untuk karya komprehensif tentang tanah; kelaskan di 631.4."}]'::jsonb,
            '[{"file":"Kelas 330-339.pdf","page":20,"raw_title":"333 Ekonomi Pertanahan dan Ekonomi Energi"}]'::jsonb,
            20,
            'Tanah sebagai faktor produksi masuk ke kelas ini.
Jangan digunakan untuk karya interdisipliner tentang energi; kelaskan di 333.79.
Jangan digunakan untuk karya komprehensif tentang tanah; kelaskan di 631.4.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '334'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '334',
            'Koperasi, Sistem Perkoperasian',
            NULL,
            '334 Koperasi, Sistem Perkoperasian',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '330' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Ekonomi"},{"type":"note","text":"Ekonomi koperasi masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 330-339.pdf","page":26,"raw_title":"334 Koperasi, Sistem Perkoperasian"}]'::jsonb,
            26,
            'Ekonomi koperasi masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '335'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '335',
            'Sistem Ekonomi Sosialis dan yang Berkaitan',
            NULL,
            '335 Sistem Ekonomi Sosialis dan yang Berkaitan',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '330' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Ekonomi"},{"type":"note","text":"Karya interdisipliner tentang sistem ekonomi sosialisme dan sistem ekonomi terpusat masuk ke kelas ini."},{"type":"exclusion_note","text":"Jangan digunakan untuk sosialisme sebagai sistem politik; kelaskan di 320.531."}]'::jsonb,
            '[{"file":"Kelas 330-339.pdf","page":26,"raw_title":"335 Sistem Ekonomi Sosialis dan yang Berkaitan"}]'::jsonb,
            26,
            'Karya interdisipliner tentang sistem ekonomi sosialisme dan sistem ekonomi terpusat masuk ke kelas ini.
Jangan digunakan untuk sosialisme sebagai sistem politik; kelaskan di 320.531.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '333.01'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '333.01',
            'Filsafat dan Teori Ekonomi Pertanahan dan Ekonomi Energi',
            NULL,
            '333.01 Filsafat dan Teori Ekonomi Pertanahan dan Ekonomi Energi',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '333' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Ekonomi"}]'::jsonb,
            '[{"file":"Kelas 330-339.pdf","page":21,"raw_title":"333.01 Filsafat dan Teori Ekonomi Pertanahan dan Ekonomi Energi"}]'::jsonb,
            21,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '333.1'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '333.1',
            'Penguasaan Tanah oleh Negara, Penguasaan Tanah oleh Pemerintah',
            NULL,
            '333.1 Penguasaan Tanah oleh Negara, Penguasaan Tanah oleh Pemerintah',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '333' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Ekonomi"}]'::jsonb,
            '[{"file":"Kelas 330-339.pdf","page":22,"raw_title":"333.1 Penguasaan Tanah oleh Negara, Penguasaan Tanah oleh Pemerintah"}]'::jsonb,
            22,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '333.2'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '333.2',
            'Penguasaan Tanah oleh Lembaga Nonpemerintah',
            NULL,
            '333.2 Penguasaan Tanah oleh Lembaga Nonpemerintah',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '333' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Ekonomi"}]'::jsonb,
            '[{"file":"Kelas 330-339.pdf","page":22,"raw_title":"333.2 Penguasaan Tanah oleh Lembaga Nonpemerintah"}]'::jsonb,
            22,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '333.002 - 333.009'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '333.002 - 333.009',
            'Subdivisi Standar dari Ekonomi Pertanahan dan Ekonomi Energi',
            NULL,
            '333.002 - 333.009 Subdivisi Standar dari Ekonomi Pertanahan dan Ekonomi Energi',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '333' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'number_range',
            'verified',
            'pending',
            TRUE,
            FALSE,
            '[{"type":"group_header","text":"Ilmu Ekonomi"}]'::jsonb,
            '[{"file":"Kelas 330-339.pdf","page":20,"raw_title":"333.002 - 333.009 Subdivisi Standar dari Ekonomi Pertanahan dan Ekonomi Energi"}]'::jsonb,
            20,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '333.003'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '333.003',
            'Kamus Ekonomi Pertanahan dan Ekonomi Energi, Ensiklopedia Ekonomi Pertanahan dan Ekonomi Energi,',
            NULL,
            '333.003 Kamus Ekonomi Pertanahan dan Ekonomi Energi, Ensiklopedia Ekonomi Pertanahan dan Ekonomi Energi,',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '333' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Ekonomi"},{"type":"note","text":"Konkordans Ekonomi Pertanahan dan Ekonomi Energi"}]'::jsonb,
            '[{"file":"Kelas 330-339.pdf","page":21,"raw_title":"333.003 Kamus Ekonomi Pertanahan dan Ekonomi Energi, Ensiklopedia Ekonomi Pertanahan dan Ekonomi Energi,"}]'::jsonb,
            21,
            'Konkordans Ekonomi Pertanahan dan Ekonomi Energi'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '333.3'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '333.3',
            'Penguasaan Tanah dan Sumber Daya Alam oleh Perorangan',
            NULL,
            '333.3 Penguasaan Tanah dan Sumber Daya Alam oleh Perorangan',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '333' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Ekonomi"},{"type":"note","text":"Kepemilikan tanah, sertifikat tanah, tanah milik pribadi masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 330-339.pdf","page":22,"raw_title":"333.3 Penguasaan Tanah dan Sumber Daya Alam oleh Perorangan"}]'::jsonb,
            22,
            'Kepemilikan tanah, sertifikat tanah, tanah milik pribadi masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '333.4'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '333.4',
            'Tanah Tak Bertuan',
            NULL,
            '333.4 Tanah Tak Bertuan',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '333' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Ekonomi"}]'::jsonb,
            '[{"file":"Kelas 330-339.pdf","page":23,"raw_title":"333.4 Tanah Tak Bertuan"}]'::jsonb,
            23,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '333.005'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '333.005',
            'Terbitan Berseri Ekonomi Pertanahan dan Ekonomi Energi, Terbitan Berkala Ekonomi Pertanahan dan Ekonomi Energi',
            NULL,
            '333.005 Terbitan Berseri Ekonomi Pertanahan dan Ekonomi Energi, Terbitan Berkala Ekonomi Pertanahan dan Ekonomi Energi',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '333' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Ekonomi"},{"type":"note","text":"Majalah ekonomi pertanahan dan ekonomi energi, jurnal ekonomi pertanahan dan ekonomi energi, buletin ekonomi pertanahan dan"},{"type":"note","text":"ekonomi energi masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 330-339.pdf","page":21,"raw_title":"333.005 Terbitan Berseri Ekonomi Pertanahan dan Ekonomi Energi, Terbitan Berkala Ekonomi Pertanahan dan Ekonomi Energi"}]'::jsonb,
            21,
            'Majalah ekonomi pertanahan dan ekonomi energi, jurnal ekonomi pertanahan dan ekonomi energi, buletin ekonomi pertanahan dan
ekonomi energi masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '333.5'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '333.5',
            'Sewa Menyewa Tanah',
            NULL,
            '333.5 Sewa Menyewa Tanah',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '333' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Ekonomi"},{"type":"note","text":"Sumber Daya Alam dan Energi"}]'::jsonb,
            '[{"file":"Kelas 330-339.pdf","page":23,"raw_title":"333.5 Sewa Menyewa Tanah"}]'::jsonb,
            23,
            'Sumber Daya Alam dan Energi'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '333.007'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '333.007',
            'Pendidikan Ekonomi Pertanahan dan Ekonomi Energi, Pelatihan Ekonomi Pertanahan dan Ekonomi Energi',
            NULL,
            '333.007 Pendidikan Ekonomi Pertanahan dan Ekonomi Energi, Pelatihan Ekonomi Pertanahan dan Ekonomi Energi',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '333' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Ekonomi"}]'::jsonb,
            '[{"file":"Kelas 330-339.pdf","page":21,"raw_title":"333.007 Pendidikan Ekonomi Pertanahan dan Ekonomi Energi, Pelatihan Ekonomi Pertanahan dan Ekonomi Energi"}]'::jsonb,
            21,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '333.7'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '333.7',
            'Sumber Daya Alam dan Energi, Lingkungan',
            NULL,
            '333.7 Sumber Daya Alam dan Energi, Lingkungan',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '333' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Ekonomi"},{"type":"note","text":"Karya interdisipliner tentang sumber daya alam, karya interdisipliner tentang lingkungan masuk ke kelas ini."},{"type":"note","text":"Begitu juga potensi ekonomi."},{"type":"exclusion_note","text":"Jangan digunakan untuk karya interdisipliner tentang energi; kelaskan di 333.79."}]'::jsonb,
            '[{"file":"Kelas 330-339.pdf","page":23,"raw_title":"333.7 Sumber Daya Alam dan Energi, Lingkungan"}]'::jsonb,
            23,
            'Karya interdisipliner tentang sumber daya alam, karya interdisipliner tentang lingkungan masuk ke kelas ini.
Begitu juga potensi ekonomi.
Jangan digunakan untuk karya interdisipliner tentang energi; kelaskan di 333.79.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '333.08'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '333.08',
            'Survei Tanah, Survei Pertanahan',
            NULL,
            '333.08 Survei Tanah, Survei Pertanahan',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '333' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Ekonomi"},{"type":"note","text":"Penguasaan Tanah"}]'::jsonb,
            '[{"file":"Kelas 330-339.pdf","page":21,"raw_title":"333.08 Survei Tanah, Survei Pertanahan"}]'::jsonb,
            21,
            'Penguasaan Tanah'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '333.8'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '333.8',
            'Sumber Daya Alam di Bawah Permukaan Tanah',
            NULL,
            '333.8 Sumber Daya Alam di Bawah Permukaan Tanah',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '333' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Ekonomi"},{"type":"note","text":"Sumber daya material strategis masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 330-339.pdf","page":25,"raw_title":"333.8 Sumber Daya Alam di Bawah Permukaan Tanah"}]'::jsonb,
            25,
            'Sumber daya material strategis masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '333.009'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '333.009',
            'Sejarah Ekonomi Pertanahan dan Ekonomi Energi, Lokasi Geografis Tertentu Ekonomi Pertanahan dan Ekonomi',
            NULL,
            '333.009 Sejarah Ekonomi Pertanahan dan Ekonomi Energi, Lokasi Geografis Tertentu Ekonomi Pertanahan dan Ekonomi',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '333' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Ekonomi"},{"type":"note","text":"Energi"},{"type":"note","text":"Tambahkan notasi dari Tabel 2 atau Tabel 2 Perluasan Wilayah Indonesia apabila diperlukan."},{"type":"example","text":"Contoh: ekonomi pertanahan dan ekonomi energi di Indonesia 333.009598, sejarah ekonomi pertanahan dan ekonomi energi di"},{"type":"note","text":"indonesia 333.009598."}]'::jsonb,
            '[{"file":"Kelas 330-339.pdf","page":21,"raw_title":"333.009 Sejarah Ekonomi Pertanahan dan Ekonomi Energi, Lokasi Geografis Tertentu Ekonomi Pertanahan dan Ekonomi"}]'::jsonb,
            21,
            'Energi
Tambahkan notasi dari Tabel 2 atau Tabel 2 Perluasan Wilayah Indonesia apabila diperlukan.
Contoh: ekonomi pertanahan dan ekonomi energi di Indonesia 333.009598, sejarah ekonomi pertanahan dan ekonomi energi di
indonesia 333.009598.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '333.9'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '333.9',
            'Sumber Daya Alam Lainnya',
            NULL,
            '333.9 Sumber Daya Alam Lainnya',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '333' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Ekonomi"}]'::jsonb,
            '[{"file":"Kelas 330-339.pdf","page":25,"raw_title":"333.9 Sumber Daya Alam Lainnya"}]'::jsonb,
            25,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '333.0025'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '333.0025',
            'Direktori Ekonomi Pertanahan dan Ekonomi Energi',
            NULL,
            '333.0025 Direktori Ekonomi Pertanahan dan Ekonomi Energi',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '333' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Ekonomi"}]'::jsonb,
            '[{"file":"Kelas 330-339.pdf","page":21,"raw_title":"333.0025 Direktori Ekonomi Pertanahan dan Ekonomi Energi"}]'::jsonb,
            21,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '333.314 - 333.319'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '333.314 - 333.319',
            'Reformasi Tanah di Lokasi Tertentu',
            NULL,
            '333.314 - 333.319 Reformasi Tanah di Lokasi Tertentu',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '333' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'number_range',
            'verified',
            'pending',
            TRUE,
            FALSE,
            '[{"type":"group_header","text":"Ilmu Ekonomi"},{"type":"note","text":"Tambahkan pada nomor dasar 333.31 notasi 4 - 9 dari Tabel 2 ."},{"type":"example","text":"Contoh: reformasi tanah di Amerika Latin 333.318."}]'::jsonb,
            '[{"file":"Kelas 330-339.pdf","page":22,"raw_title":"333.314 - 333.319 Reformasi Tanah di Lokasi Tertentu"}]'::jsonb,
            22,
            'Tambahkan pada nomor dasar 333.31 notasi 4 - 9 dari Tabel 2 .
Contoh: reformasi tanah di Amerika Latin 333.318.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '334.1'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '334.1',
            'Membangun Koperasi, Mendirikan Koperasi',
            NULL,
            '334.1 Membangun Koperasi, Mendirikan Koperasi',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '334' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Ekonomi"}]'::jsonb,
            '[{"file":"Kelas 330-339.pdf","page":26,"raw_title":"334.1 Membangun Koperasi, Mendirikan Koperasi"}]'::jsonb,
            26,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '334.5'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '334.5',
            'Koperasi Konsumen',
            NULL,
            '334.5 Koperasi Konsumen',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '334' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Ekonomi"}]'::jsonb,
            '[{"file":"Kelas 330-339.pdf","page":26,"raw_title":"334.5 Koperasi Konsumen"}]'::jsonb,
            26,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '334.6'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '334.6',
            'Koperasi Produsen',
            NULL,
            '334.6 Koperasi Produsen',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '334' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Ekonomi"}]'::jsonb,
            '[{"file":"Kelas 330-339.pdf","page":26,"raw_title":"334.6 Koperasi Produsen"}]'::jsonb,
            26,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '334.09598'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '334.09598',
            'Koperasi Indonesia, Sistem Koperasi Indonesia',
            NULL,
            '334.09598 Koperasi Indonesia, Sistem Koperasi Indonesia',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '334' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Ekonomi"}]'::jsonb,
            '[{"file":"Kelas 330-339.pdf","page":26,"raw_title":"334.09598 Koperasi Indonesia, Sistem Koperasi Indonesia"}]'::jsonb,
            26,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '335.001'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '335.001',
            'Filsafat dan Teori Sosialisme',
            NULL,
            '335.001 Filsafat dan Teori Sosialisme',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '335' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Ekonomi"}]'::jsonb,
            '[{"file":"Kelas 330-339.pdf","page":26,"raw_title":"335.001 Filsafat dan Teori Sosialisme"}]'::jsonb,
            26,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '335.1'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '335.1',
            'Sosialisme yang Berasal dari Inggris',
            NULL,
            '335.1 Sosialisme yang Berasal dari Inggris',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '335' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Ekonomi"},{"type":"note","text":"Sosialisme utopia, sosialisme Fabian, sosialisme Guild masuk ke kelas ini."},{"type":"note","text":"Begitu juga Owenisme."}]'::jsonb,
            '[{"file":"Kelas 330-339.pdf","page":27,"raw_title":"335.1 Sosialisme yang Berasal dari Inggris"}]'::jsonb,
            27,
            'Sosialisme utopia, sosialisme Fabian, sosialisme Guild masuk ke kelas ini.
Begitu juga Owenisme.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '335.001 - 335.009'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '335.001 - 335.009',
            'Subdivisi Standar dari Keuangan Negara',
            NULL,
            '335.001 - 335.009 Subdivisi Standar dari Keuangan Negara',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '335' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'number_range',
            'verified',
            'pending',
            TRUE,
            FALSE,
            '[{"type":"group_header","text":"Ilmu Ekonomi"}]'::jsonb,
            '[{"file":"Kelas 330-339.pdf","page":26,"raw_title":"335.001 - 335.009 Subdivisi Standar dari Keuangan Negara"}]'::jsonb,
            26,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '335.02'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '335.02',
            'Sistem Ekonomi Utopia',
            NULL,
            '335.02 Sistem Ekonomi Utopia',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '335' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Ekonomi"},{"type":"exclusion_note","text":"Jangan digunakan untuk sosialisme utopia; kelaskan di 335.1."},{"type":"note","text":"Sosialisme Non-Marxisme dan Sosialisme Marxisme"}]'::jsonb,
            '[{"file":"Kelas 330-339.pdf","page":26,"raw_title":"335.02 Sistem Ekonomi Utopia"}]'::jsonb,
            26,
            'Jangan digunakan untuk sosialisme utopia; kelaskan di 335.1.
Sosialisme Non-Marxisme dan Sosialisme Marxisme'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '335.2'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '335.2',
            'Sosialisme yang Berasal dari Prancis',
            NULL,
            '335.2 Sosialisme yang Berasal dari Prancis',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '335' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Ekonomi"},{"type":"note","text":"Babouvisme, Ikarianisme, Saint-Simonisme, Fourierisme, Phalansterianisme masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 330-339.pdf","page":27,"raw_title":"335.2 Sosialisme yang Berasal dari Prancis"}]'::jsonb,
            27,
            'Babouvisme, Ikarianisme, Saint-Simonisme, Fourierisme, Phalansterianisme masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '335.3'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '335.3',
            'Sosialisme yang Berasal dari Amerika',
            NULL,
            '335.3 Sosialisme yang Berasal dari Amerika',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '335' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Ekonomi"}]'::jsonb,
            '[{"file":"Kelas 330-339.pdf","page":27,"raw_title":"335.3 Sosialisme yang Berasal dari Amerika"}]'::jsonb,
            27,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '335.4'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '335.4',
            'Sistem Ekonomi Marxisme, Marksisme',
            NULL,
            '335.4 Sistem Ekonomi Marxisme, Marksisme',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '335' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Ekonomi"},{"type":"exclusion_note","text":"Jangan digunakan untuk Marxisme sebagai sistem politik; kelaskan di 320.5315."}]'::jsonb,
            '[{"file":"Kelas 330-339.pdf","page":27,"raw_title":"335.4 Sistem Ekonomi Marxisme, Marksisme"}]'::jsonb,
            27,
            'Jangan digunakan untuk Marxisme sebagai sistem politik; kelaskan di 320.5315.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '335.5'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '335.5',
            'Sistem Ekonomi Demokratik Sosialisme, Sistem Ekonomi Sosialisme Demokratik',
            NULL,
            '335.5 Sistem Ekonomi Demokratik Sosialisme, Sistem Ekonomi Sosialisme Demokratik',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '335' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Ekonomi"},{"type":"note","text":"Sosialisme demokrasi masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 330-339.pdf","page":28,"raw_title":"335.5 Sistem Ekonomi Demokratik Sosialisme, Sistem Ekonomi Sosialisme Demokratik"}]'::jsonb,
            28,
            'Sosialisme demokrasi masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '335.6'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '335.6',
            'Sistem Ekonomi Fasisme, Sistem Ekonomi Nazisme',
            NULL,
            '335.6 Sistem Ekonomi Fasisme, Sistem Ekonomi Nazisme',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '335' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Ekonomi"},{"type":"exclusion_note","text":"Jangan digunakan untuk fasisme dan nazisme sebagai sistem politik; kelaskan di 320.533."}]'::jsonb,
            '[{"file":"Kelas 330-339.pdf","page":28,"raw_title":"335.6 Sistem Ekonomi Fasisme, Sistem Ekonomi Nazisme"}]'::jsonb,
            28,
            'Jangan digunakan untuk fasisme dan nazisme sebagai sistem politik; kelaskan di 320.533.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '335.7'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '335.7',
            'Sosialisme Kristen',
            NULL,
            '335.7 Sosialisme Kristen',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '335' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Ekonomi"}]'::jsonb,
            '[{"file":"Kelas 330-339.pdf","page":28,"raw_title":"335.7 Sosialisme Kristen"}]'::jsonb,
            28,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '335.8'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '335.8',
            'Sosialisme Lainnya',
            NULL,
            '335.8 Sosialisme Lainnya',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '335' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Ekonomi"},{"type":"note","text":"Sindikalisme, anarkisme masuk ke kelas ini."},{"type":"exclusion_note","text":"Jangan digunakan untuk anarkisme sebagai sistem politik; kelaskan di 320.57."},{"type":"note","text":"Keuangan Negara"}]'::jsonb,
            '[{"file":"Kelas 330-339.pdf","page":28,"raw_title":"335.8 Sosialisme Lainnya"}]'::jsonb,
            28,
            'Sindikalisme, anarkisme masuk ke kelas ini.
Jangan digunakan untuk anarkisme sebagai sistem politik; kelaskan di 320.57.
Keuangan Negara'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '335.009'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '335.009',
            'Sejarah Sosialisme, Lokasi Geografis Tertentu Sosialisme',
            NULL,
            '335.009 Sejarah Sosialisme, Lokasi Geografis Tertentu Sosialisme',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '335' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Ekonomi"},{"type":"note","text":"Tambahkan notasi dari Tabel 2 atau Tabel 2 Perluasan Wilayah Indonesia apabila diperlukan."},{"type":"example","text":"Contoh: sistem ekonomi sosialisme di Indonesia 335.009598, sejarah sistem ekonomi sosialisme di indonesia 335.009598."}]'::jsonb,
            '[{"file":"Kelas 330-339.pdf","page":26,"raw_title":"335.009 Sejarah Sosialisme, Lokasi Geografis Tertentu Sosialisme"}]'::jsonb,
            26,
            'Tambahkan notasi dari Tabel 2 atau Tabel 2 Perluasan Wilayah Indonesia apabila diperlukan.
Contoh: sistem ekonomi sosialisme di Indonesia 335.009598, sejarah sistem ekonomi sosialisme di indonesia 335.009598.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '333.11'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '333.11',
            'Akuisisi dan Pembagian Tanah',
            NULL,
            '333.11 Akuisisi dan Pembagian Tanah',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '333.1' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Ekonomi"}]'::jsonb,
            '[{"file":"Kelas 330-339.pdf","page":22,"raw_title":"333.11 Akuisisi dan Pembagian Tanah"}]'::jsonb,
            22,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '333.012'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '333.012',
            'Teori Ekonomi Persewaan',
            NULL,
            '333.012 Teori Ekonomi Persewaan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '333.01' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Ekonomi"},{"type":"note","text":"Teori sewa menyewa masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 330-339.pdf","page":21,"raw_title":"333.012 Teori Ekonomi Persewaan"}]'::jsonb,
            21,
            'Teori sewa menyewa masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '333.14'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '333.14',
            'Nasionalisasi Tanah',
            NULL,
            '333.14 Nasionalisasi Tanah',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '333.1' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Ekonomi"}]'::jsonb,
            '[{"file":"Kelas 330-339.pdf","page":22,"raw_title":"333.14 Nasionalisasi Tanah"}]'::jsonb,
            22,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '333.31'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '333.31',
            'Reformasi Tanah, Reformasi Agraria',
            NULL,
            '333.31 Reformasi Tanah, Reformasi Agraria',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '333.3' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Ekonomi"}]'::jsonb,
            '[{"file":"Kelas 330-339.pdf","page":22,"raw_title":"333.31 Reformasi Tanah, Reformasi Agraria"}]'::jsonb,
            22,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '333.33'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '333.33',
            'Transfer Kepemilikan Tanah dan Hak Guna Tanah',
            NULL,
            '333.33 Transfer Kepemilikan Tanah dan Hak Guna Tanah',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '333.3' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Ekonomi"},{"type":"note","text":"Pindah kepemilikan tanah masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 330-339.pdf","page":22,"raw_title":"333.33 Transfer Kepemilikan Tanah dan Hak Guna Tanah"}]'::jsonb,
            22,
            'Pindah kepemilikan tanah masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '333.71'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '333.71',
            'Topik Umum tentang Sumber Daya Alam dan Energi',
            NULL,
            '333.71 Topik Umum tentang Sumber Daya Alam dan Energi',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '333.7' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Ekonomi"},{"type":"note","text":"Penggunaan sumber daya alam, penggunaan energi masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 330-339.pdf","page":23,"raw_title":"333.71 Topik Umum tentang Sumber Daya Alam dan Energi"}]'::jsonb,
            23,
            'Penggunaan sumber daya alam, penggunaan energi masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '333.0072'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '333.0072',
            'Riset Penelitian Ekonomi Pertanahan dan Ekonomi Energi',
            NULL,
            '333.0072 Riset Penelitian Ekonomi Pertanahan dan Ekonomi Energi',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '333.007' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Ekonomi"},{"type":"note","text":"Eksperimen ekonomi pertanahan dan ekonomi energi masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 330-339.pdf","page":21,"raw_title":"333.0072 Riset Penelitian Ekonomi Pertanahan dan Ekonomi Energi"}]'::jsonb,
            21,
            'Eksperimen ekonomi pertanahan dan ekonomi energi masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '333.72'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '333.72',
            'Pemeliharaan, Konservasi, Perlindungan Sumber Daya Alam dan Energi',
            NULL,
            '333.72 Pemeliharaan, Konservasi, Perlindungan Sumber Daya Alam dan Energi',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '333.7' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Ekonomi"},{"type":"note","text":"Karya komprehensif tentang konservasi sumber daya alam masuk ke kelas ini."},{"type":"note","text":"Begitu juga environmentalisme."},{"type":"exclusion_note","text":"Jangan digunakan untuk konservasi ekonomi; kelaskan di 339.49."}]'::jsonb,
            '[{"file":"Kelas 330-339.pdf","page":23,"raw_title":"333.72 Pemeliharaan, Konservasi, Perlindungan Sumber Daya Alam dan Energi"}]'::jsonb,
            23,
            'Karya komprehensif tentang konservasi sumber daya alam masuk ke kelas ini.
Begitu juga environmentalisme.
Jangan digunakan untuk konservasi ekonomi; kelaskan di 339.49.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '333.73'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '333.73',
            'Tanah, Lahan',
            NULL,
            '333.73 Tanah, Lahan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '333.7' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Ekonomi"},{"type":"note","text":"Aspek lain selain kepemilikan tanah."},{"type":"note","text":"Kebijakan pemerintah mengenai tanah masuk ke kelas ini."},{"type":"note","text":"Begitu juga kondisi fisik tanah."}]'::jsonb,
            '[{"file":"Kelas 330-339.pdf","page":23,"raw_title":"333.73 Tanah, Lahan"}]'::jsonb,
            23,
            'Aspek lain selain kepemilikan tanah.
Kebijakan pemerintah mengenai tanah masuk ke kelas ini.
Begitu juga kondisi fisik tanah.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '333.74'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '333.74',
            'Tanah Berumput',
            NULL,
            '333.74 Tanah Berumput',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '333.7' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Ekonomi"},{"type":"note","text":"Tanah gersang, tanah semi gersang masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 330-339.pdf","page":23,"raw_title":"333.74 Tanah Berumput"}]'::jsonb,
            23,
            'Tanah gersang, tanah semi gersang masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '333.75'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '333.75',
            'Tanah Hutan, Hutan Hujan',
            NULL,
            '333.75 Tanah Hutan, Hutan Hujan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '333.7' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Ekonomi"},{"type":"note","text":"Sumber daya hutan masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 330-339.pdf","page":24,"raw_title":"333.75 Tanah Hutan, Hutan Hujan"}]'::jsonb,
            24,
            'Sumber daya hutan masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '333.76'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '333.76',
            'Tanah Pertanian, Lahan Pertanian, Tanah Perkebunan, Lahan Perkebunan',
            NULL,
            '333.76 Tanah Pertanian, Lahan Pertanian, Tanah Perkebunan, Lahan Perkebunan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '333.7' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Ekonomi"},{"type":"note","text":"Sawah dan persawahan, kebun dan perkebunan masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 330-339.pdf","page":24,"raw_title":"333.76 Tanah Pertanian, Lahan Pertanian, Tanah Perkebunan, Lahan Perkebunan"}]'::jsonb,
            24,
            'Sawah dan persawahan, kebun dan perkebunan masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '333.77'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '333.77',
            'Tanah Perkotaan, Lahan Perkotaan',
            NULL,
            '333.77 Tanah Perkotaan, Lahan Perkotaan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '333.7' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Ekonomi"}]'::jsonb,
            '[{"file":"Kelas 330-339.pdf","page":24,"raw_title":"333.77 Tanah Perkotaan, Lahan Perkotaan"}]'::jsonb,
            24,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '333.78'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '333.78',
            'Tanah Rekreasi dan Tanah Liar',
            NULL,
            '333.78 Tanah Rekreasi dan Tanah Liar',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '333.7' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Ekonomi"}]'::jsonb,
            '[{"file":"Kelas 330-339.pdf","page":24,"raw_title":"333.78 Tanah Rekreasi dan Tanah Liar"}]'::jsonb,
            24,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '333.79'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '333.79',
            'Energi, Ekonomi Sumber Daya, Sumber Energi',
            NULL,
            '333.79 Energi, Ekonomi Sumber Daya, Sumber Energi',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '333.7' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Ekonomi"},{"type":"note","text":"Karya interdisipliner tentang energi masuk ke kelas ini."},{"type":"note","text":"Begitu juga manajemen energi."}]'::jsonb,
            '[{"file":"Kelas 330-339.pdf","page":24,"raw_title":"333.79 Energi, Ekonomi Sumber Daya, Sumber Energi"}]'::jsonb,
            24,
            'Karya interdisipliner tentang energi masuk ke kelas ini.
Begitu juga manajemen energi.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '333.82'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '333.82',
            'Sumber Daya Alam yang Berasal dari Fosil',
            NULL,
            '333.82 Sumber Daya Alam yang Berasal dari Fosil',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '333.8' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Ekonomi"},{"type":"note","text":"Energi yang tidak dapat diperbaharui masuk ke kelas ini."},{"type":"note","text":"Begitu juga minyak bumi, batubara, gas alam."}]'::jsonb,
            '[{"file":"Kelas 330-339.pdf","page":25,"raw_title":"333.82 Sumber Daya Alam yang Berasal dari Fosil"}]'::jsonb,
            25,
            'Energi yang tidak dapat diperbaharui masuk ke kelas ini.
Begitu juga minyak bumi, batubara, gas alam.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '333.85'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '333.85',
            'Sumber Daya Mineral',
            NULL,
            '333.85 Sumber Daya Mineral',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '333.8' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Ekonomi"},{"type":"note","text":"Uranium, bauksit, timah, emas, perak, platinum, dan lain-lain ditinjau dari segi ekonomi sumber daya masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 330-339.pdf","page":25,"raw_title":"333.85 Sumber Daya Mineral"}]'::jsonb,
            25,
            'Uranium, bauksit, timah, emas, perak, platinum, dan lain-lain ditinjau dari segi ekonomi sumber daya masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '333.88'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '333.88',
            'Sumber Daya Panas Bumi',
            NULL,
            '333.88 Sumber Daya Panas Bumi',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '333.8' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Ekonomi"}]'::jsonb,
            '[{"file":"Kelas 330-339.pdf","page":25,"raw_title":"333.88 Sumber Daya Panas Bumi"}]'::jsonb,
            25,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '333.91'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '333.91',
            'Air dan Tanah yang Berdekatan dengan Sumber Air',
            NULL,
            '333.91 Air dan Tanah yang Berdekatan dengan Sumber Air',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '333.9' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Ekonomi"},{"type":"note","text":"Karya komprehensif tentang ekonomi sumber daya air dan pengairan masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 330-339.pdf","page":25,"raw_title":"333.91 Air dan Tanah yang Berdekatan dengan Sumber Air"}]'::jsonb,
            25,
            'Karya komprehensif tentang ekonomi sumber daya air dan pengairan masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '333.95'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '333.95',
            'Sumber Daya Hayati',
            NULL,
            '333.95 Sumber Daya Hayati',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '333.9' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Ekonomi"},{"type":"note","text":"Keanekaragaman hayati, biosfer masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 330-339.pdf","page":25,"raw_title":"333.95 Sumber Daya Hayati"}]'::jsonb,
            25,
            'Keanekaragaman hayati, biosfer masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '333.332'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '333.332',
            'Nilai dan Harga Tanah',
            NULL,
            '333.332 Nilai dan Harga Tanah',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '333.33' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Ekonomi"}]'::jsonb,
            '[{"file":"Kelas 330-339.pdf","page":22,"raw_title":"333.332 Nilai dan Harga Tanah"}]'::jsonb,
            22,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '333.333'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '333.333',
            'Jual Beli Tanah dan Tanah Pemberian',
            NULL,
            '333.333 Jual Beli Tanah dan Tanah Pemberian',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '333.33' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Ekonomi"},{"type":"note","text":"Tanah warisan masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 330-339.pdf","page":22,"raw_title":"333.333 Jual Beli Tanah dan Tanah Pemberian"}]'::jsonb,
            22,
            'Tanah warisan masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '333.792'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '333.792',
            'Energi Ekonomi Primer',
            NULL,
            '333.792 Energi Ekonomi Primer',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '333.79' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Ekonomi"},{"type":"note","text":"Energi matahari, energi nuklir masuk ke kelas ini."},{"type":"note","text":"Begitu juga aspek ekonomi dan aspek finansial dari energi primer."}]'::jsonb,
            '[{"file":"Kelas 330-339.pdf","page":24,"raw_title":"333.792 Energi Ekonomi Primer"}]'::jsonb,
            24,
            'Energi matahari, energi nuklir masuk ke kelas ini.
Begitu juga aspek ekonomi dan aspek finansial dari energi primer.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '333.793'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '333.793',
            'Energi Ekonomi Sekunder',
            NULL,
            '333.793 Energi Ekonomi Sekunder',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '333.79' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Ekonomi"},{"type":"note","text":"Energi listrik, energi dari sampah masuk ke kelas ini."},{"type":"note","text":"Begitu juga aspek ekonomi dan aspek finansial dari energi sekunder."},{"type":"note","text":"Begitu juga penggunaan listrik."}]'::jsonb,
            '[{"file":"Kelas 330-339.pdf","page":24,"raw_title":"333.793 Energi Ekonomi Sekunder"}]'::jsonb,
            24,
            'Energi listrik, energi dari sampah masuk ke kelas ini.
Begitu juga aspek ekonomi dan aspek finansial dari energi sekunder.
Begitu juga penggunaan listrik.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '333.794'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '333.794',
            'Energi yang Dapat Diperbaharui',
            NULL,
            '333.794 Energi yang Dapat Diperbaharui',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '333.79' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Ekonomi"},{"type":"note","text":"Energi alternatif masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 330-339.pdf","page":24,"raw_title":"333.794 Energi yang Dapat Diperbaharui"}]'::jsonb,
            24,
            'Energi alternatif masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '333.954'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '333.954',
            'Sumber Daya Alam Liar',
            NULL,
            '333.954 Sumber Daya Alam Liar',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '333.95' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Ekonomi"},{"type":"note","text":"Manajemen konservasi alam liar, karya komprehensif tentang suaka margasatwa masuk ke kelas ini."},{"type":"note","text":"Koperasi"}]'::jsonb,
            '[{"file":"Kelas 330-339.pdf","page":25,"raw_title":"333.954 Sumber Daya Alam Liar"}]'::jsonb,
            25,
            'Manajemen konservasi alam liar, karya komprehensif tentang suaka margasatwa masuk ke kelas ini.
Koperasi'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '333.7916'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '333.7916',
            'Konservasi Energi',
            NULL,
            '333.7916 Konservasi Energi',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '333.79' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Ekonomi"}]'::jsonb,
            '[{"file":"Kelas 330-339.pdf","page":24,"raw_title":"333.7916 Konservasi Energi"}]'::jsonb,
            24,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '333.9539'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '333.9539',
            'Sumber Daya Biomas',
            NULL,
            '333.9539 Sumber Daya Biomas',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '333.95' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Ekonomi"},{"type":"note","text":"Karya interdisipliner tentang biomas masuk ke kelas ini."},{"type":"note","text":"Begitu juga biofuel."}]'::jsonb,
            '[{"file":"Kelas 330-339.pdf","page":25,"raw_title":"333.9539 Sumber Daya Biomas"}]'::jsonb,
            25,
            'Karya interdisipliner tentang biomas masuk ke kelas ini.
Begitu juga biofuel.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '333.31598'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '333.31598',
            'Reformasi Tanah di Indonesia, Reformasi Agraria di Indonesia',
            NULL,
            '333.31598 Reformasi Tanah di Indonesia, Reformasi Agraria di Indonesia',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '333.31' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Ekonomi"},{"type":"note","text":"Tambahkan pada nomor dasar 333.31 notasi dari Tabel 2 Perluasan Wilayah Indonesia untuk lokasi yang lebih rinci."},{"type":"example","text":"Contoh: reformasi tanah di Kabupaten Fakfak 333.315988321."}]'::jsonb,
            '[{"file":"Kelas 330-339.pdf","page":22,"raw_title":"333.31598 Reformasi Tanah di Indonesia, Reformasi Agraria di Indonesia"}]'::jsonb,
            22,
            'Tambahkan pada nomor dasar 333.31 notasi dari Tabel 2 Perluasan Wilayah Indonesia untuk lokasi yang lebih rinci.
Contoh: reformasi tanah di Kabupaten Fakfak 333.315988321.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '334.6810009598'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '334.6810009598',
            'Koperasi Produsen di Indonesia',
            NULL,
            '334.6810009598 Koperasi Produsen di Indonesia',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '334.6' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Ekonomi"},{"type":"note","text":"Sistem Ekonomi Sosialis dan yang Berkaitan"}]'::jsonb,
            '[{"file":"Kelas 330-339.pdf","page":26,"raw_title":"334.6810009598 Koperasi Produsen di Indonesia"}]'::jsonb,
            26,
            'Sistem Ekonomi Sosialis dan yang Berkaitan'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '335.43'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '335.43',
            'Sosialisme Komunisme',
            NULL,
            '335.43 Sosialisme Komunisme',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '335.4' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Ekonomi"},{"type":"note","text":"Sistem ekonomi terpusat, sistem ekonomi bekas negara Uni Soviet masuk ke kelas ini."},{"type":"exclusion_note","text":"Jangan digunakan untuk komunisme sebagai sistem politik; kelaskan di 320.532."}]'::jsonb,
            '[{"file":"Kelas 330-339.pdf","page":27,"raw_title":"335.43 Sosialisme Komunisme"}]'::jsonb,
            27,
            'Sistem ekonomi terpusat, sistem ekonomi bekas negara Uni Soviet masuk ke kelas ini.
Jangan digunakan untuk komunisme sebagai sistem politik; kelaskan di 320.532.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '335.433'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '335.433',
            'Sosialisme Trotskyist',
            NULL,
            '335.433 Sosialisme Trotskyist',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '335.43' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Ekonomi"}]'::jsonb,
            '[{"file":"Kelas 330-339.pdf","page":27,"raw_title":"335.433 Sosialisme Trotskyist"}]'::jsonb,
            27,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '335.437'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '335.437',
            'Studi Komparasi Sistem Ekonomi, Perbandingan Sistem Ekonomi',
            NULL,
            '335.437 Studi Komparasi Sistem Ekonomi, Perbandingan Sistem Ekonomi',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '335.43' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Ekonomi"},{"type":"note","text":"Perbandingan antara sistem ekonomi komunisme dengan kapitalisme, perbandingan koperasi, perbandingan demokratik sosialisme"},{"type":"note","text":"dengan sistem ekonomi lainnya, dan lain-lain masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 330-339.pdf","page":28,"raw_title":"335.437 Studi Komparasi Sistem Ekonomi, Perbandingan Sistem Ekonomi"}]'::jsonb,
            28,
            'Perbandingan antara sistem ekonomi komunisme dengan kapitalisme, perbandingan koperasi, perbandingan demokratik sosialisme
dengan sistem ekonomi lainnya, dan lain-lain masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '335.4112'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '335.4112',
            'Dialektikal Materialisme',
            NULL,
            '335.4112 Dialektikal Materialisme',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '335.4' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Ekonomi"}]'::jsonb,
            '[{"file":"Kelas 330-339.pdf","page":27,"raw_title":"335.4112 Dialektikal Materialisme"}]'::jsonb,
            27,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '335.4344'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '335.4344',
            'Titoisme, Sosialisme Tito',
            NULL,
            '335.4344 Titoisme, Sosialisme Tito',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '335.43' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Ekonomi"}]'::jsonb,
            '[{"file":"Kelas 330-339.pdf","page":27,"raw_title":"335.4344 Titoisme, Sosialisme Tito"}]'::jsonb,
            27,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '335.4345'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '335.4345',
            'Sosialisme Komunisme Cina Tiongkok',
            NULL,
            '335.4345 Sosialisme Komunisme Cina Tiongkok',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '335.43' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Ekonomi"},{"type":"note","text":"Maoisme, Sosialisme Mao masuk ke kelas ini."},{"type":"note","text":"Begitu juga sosialisme komunisme Vietnam."}]'::jsonb,
            '[{"file":"Kelas 330-339.pdf","page":27,"raw_title":"335.4345 Sosialisme Komunisme Cina Tiongkok"}]'::jsonb,
            27,
            'Maoisme, Sosialisme Mao masuk ke kelas ini.
Begitu juga sosialisme komunisme Vietnam.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '335.4347'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '335.4347',
            'Castroisme, Sosialisme Castro',
            NULL,
            '335.4347 Castroisme, Sosialisme Castro',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '335.43' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Ekonomi"},{"type":"note","text":"Ide-ide Che Guevara masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 330-339.pdf","page":28,"raw_title":"335.4347 Castroisme, Sosialisme Castro"}]'::jsonb,
            28,
            'Ide-ide Che Guevara masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    RAISE NOTICE 'DDC 333–335 (Ekonomi Lahan, Energi, Koperasi & Sosialisme) Selesai: % baru dimasukkan, % dilewati.', v_inserted_count, v_skipped_count;
END $$;
