-- ====================================================================
-- Maktabah Elektronik — DDC 618–619 (Ginekologi, Pediatri & Kedokteran Hewan) (Bagian 10 dari 24)
-- Total Entri: 68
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
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '618'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '618',
            'Ginekologi, Obstetri, Pediatri, Geriatri',
            NULL,
            '618 Ginekologi, Obstetri, Pediatri, Geriatri',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '610' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"},{"type":"note","text":"Ginekologi dan obstetri masuk ke kelas ini."},{"type":"exclusion_note","text":"Jangan digunakan untuk ginekologi saja; kelaskan di 618.1."},{"type":"exclusion_note","text":"Jangan digunakan untuk obstetri saja; kelaskan di 618.2."},{"type":"exclusion_note","text":"Jangan digunakan untuk pediatri saja; kelaskan di 618.92."},{"type":"exclusion_note","text":"Jangan digunakan untuk geriatri saja; kelaskan di 618.97."},{"type":"note","text":"Subdivisi Standar dari Ginekologi dan Obstetri"}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":91,"raw_title":"618 Ginekologi, Obstetri, Pediatri, Geriatri"}]'::jsonb,
            91,
            'Ginekologi dan obstetri masuk ke kelas ini.
Jangan digunakan untuk ginekologi saja; kelaskan di 618.1.
Jangan digunakan untuk obstetri saja; kelaskan di 618.2.
Jangan digunakan untuk pediatri saja; kelaskan di 618.92.
Jangan digunakan untuk geriatri saja; kelaskan di 618.97.
Subdivisi Standar dari Ginekologi dan Obstetri'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '618.001'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '618.001',
            'Filsafat dan Teori Ginekologi dan Obstetri',
            NULL,
            '618.001 Filsafat dan Teori Ginekologi dan Obstetri',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '618' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":91,"raw_title":"618.001 Filsafat dan Teori Ginekologi dan Obstetri"}]'::jsonb,
            91,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '618.1'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '618.1',
            'Ginekologi',
            NULL,
            '618.1 Ginekologi',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '618' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"},{"type":"note","text":"Ginekologi: ilmu tentang penyakit wanita."},{"type":"note","text":"Ginekologi endokrin, endometriosis masuk ke kelas ini."},{"type":"exclusion_note","text":"Jangan digunakan untuk ginekologi geriatri; kelaskan di 618.978."},{"type":"note","text":"Subdivisi Standar dari Ginekologi"}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":92,"raw_title":"618.1 Ginekologi"}]'::jsonb,
            92,
            'Ginekologi: ilmu tentang penyakit wanita.
Ginekologi endokrin, endometriosis masuk ke kelas ini.
Jangan digunakan untuk ginekologi geriatri; kelaskan di 618.978.
Subdivisi Standar dari Ginekologi'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '618.2'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '618.2',
            'Obstetri, Obstetrik, Ilmu Kandungan, Ilmu Kebidanan',
            NULL,
            '618.2 Obstetri, Obstetrik, Ilmu Kandungan, Ilmu Kebidanan',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '618' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"},{"type":"note","text":"Karya komprehensif tentang kehamilan dan kelahiran, perawatan kehamilan dan kelahiran masuk ke kelas ini."},{"type":"note","text":"Begitu juga keperawatan maternitas, kebidanan maternitas, perawatan kebidanan."},{"type":"note","text":"Begitu juga ibu hamil."},{"type":"exclusion_note","text":"Jangan digunakan untuk kehamilan usia lanjut; kelaskan di 618.978."},{"type":"note","text":"Subdivisi Standar dari Obstetri"}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":93,"raw_title":"618.2 Obstetri, Obstetrik, Ilmu Kandungan, Ilmu Kebidanan"}]'::jsonb,
            93,
            'Karya komprehensif tentang kehamilan dan kelahiran, perawatan kehamilan dan kelahiran masuk ke kelas ini.
Begitu juga keperawatan maternitas, kebidanan maternitas, perawatan kebidanan.
Begitu juga ibu hamil.
Jangan digunakan untuk kehamilan usia lanjut; kelaskan di 618.978.
Subdivisi Standar dari Obstetri'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '618.003'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '618.003',
            'Kamus Ginekologi dan Obstetri, Ensiklopedia Ginekologi dan Obstetri, Konkordans Ginekologi dan Obstetri',
            NULL,
            '618.003 Kamus Ginekologi dan Obstetri, Ensiklopedia Ginekologi dan Obstetri, Konkordans Ginekologi dan Obstetri',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '618' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":91,"raw_title":"618.003 Kamus Ginekologi dan Obstetri, Ensiklopedia Ginekologi dan Obstetri, Konkordans Ginekologi dan Obstetri"}]'::jsonb,
            91,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '618.3'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '618.3',
            'Penyakit pada Kehamilan dan Komplikasi Kehamilan',
            NULL,
            '618.3 Penyakit pada Kehamilan dan Komplikasi Kehamilan',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '618' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":95,"raw_title":"618.3 Penyakit pada Kehamilan dan Komplikasi Kehamilan"}]'::jsonb,
            95,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '618.4'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '618.4',
            'Persalinan',
            NULL,
            '618.4 Persalinan',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '618' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"},{"type":"note","text":"Melahirkan secara normal masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":95,"raw_title":"618.4 Persalinan"}]'::jsonb,
            95,
            'Melahirkan secara normal masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '618.005'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '618.005',
            'Terbitan Berseri Ginekologi dan Obstetri, Terbitan Berkala Ginekologi dan Obstetri',
            NULL,
            '618.005 Terbitan Berseri Ginekologi dan Obstetri, Terbitan Berkala Ginekologi dan Obstetri',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '618' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"},{"type":"note","text":"Majalah ginekologi dan obstetri, jurnal ginekologi dan obstetri, buletin ginekologi dan obstetri masuk ke kelas ini."},{"type":"note","text":"Ginekologi"}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":91,"raw_title":"618.005 Terbitan Berseri Ginekologi dan Obstetri, Terbitan Berkala Ginekologi dan Obstetri"}]'::jsonb,
            91,
            'Majalah ginekologi dan obstetri, jurnal ginekologi dan obstetri, buletin ginekologi dan obstetri masuk ke kelas ini.
Ginekologi'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '618.5'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '618.5',
            'Permasalahan dalam Persalinan',
            NULL,
            '618.5 Permasalahan dalam Persalinan',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '618' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"},{"type":"note","text":"Melahirkan secara rumit masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":95,"raw_title":"618.5 Permasalahan dalam Persalinan"}]'::jsonb,
            95,
            'Melahirkan secara rumit masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '618.6'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '618.6',
            'Masa Setelah Melahirkan yang Berlangsung Normal',
            NULL,
            '618.6 Masa Setelah Melahirkan yang Berlangsung Normal',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '618' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"},{"type":"note","text":"Perawatan pasca melahirkan masuk ke kelas ini."},{"type":"note","text":"Begitu juga nifas."}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":96,"raw_title":"618.6 Masa Setelah Melahirkan yang Berlangsung Normal"}]'::jsonb,
            96,
            'Perawatan pasca melahirkan masuk ke kelas ini.
Begitu juga nifas.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '618.7'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '618.7',
            'Penyakit Setelah Melahirkan',
            NULL,
            '618.7 Penyakit Setelah Melahirkan',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '618' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"},{"type":"note","text":"Sindrom Seehan masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":96,"raw_title":"618.7 Penyakit Setelah Melahirkan"}]'::jsonb,
            96,
            'Sindrom Seehan masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '618.8'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '618.8',
            'Bedah Kebidanan',
            NULL,
            '618.8 Bedah Kebidanan',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '618' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":96,"raw_title":"618.8 Bedah Kebidanan"}]'::jsonb,
            96,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '618.92'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '618.92',
            'Pediatri, Pediatrik',
            NULL,
            '618.92 Pediatri, Pediatrik',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '618' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"},{"type":"note","text":"Pediatri: ilmu kedokteran yang mempelajari tentang penyakit bayi dan anak sampai dengan masa puber."},{"type":"note","text":"Keperawatan bayi, keperawatan balita, keperawatan anak masuk ke kelas ini."},{"type":"note","text":"Subdivisi Standar dari Pediatri"}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":97,"raw_title":"618.92 Pediatri, Pediatrik"}]'::jsonb,
            97,
            'Pediatri: ilmu kedokteran yang mempelajari tentang penyakit bayi dan anak sampai dengan masa puber.
Keperawatan bayi, keperawatan balita, keperawatan anak masuk ke kelas ini.
Subdivisi Standar dari Pediatri'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '618.97'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '618.97',
            'Geriatri, Geriatrik, Gerontik',
            NULL,
            '618.97 Geriatri, Geriatrik, Gerontik',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '618' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"},{"type":"note","text":"Geriatri: ilmu kedokteran yang mempelajari tentang penyakit pada orang lanjut usia."},{"type":"note","text":"Keperawatan pada orang lanjut usia, keperawatan pada orang usia lanjut, keperawatan pada manula dan lansia masuk ke kelas ini."},{"type":"note","text":"Begitu juga penyakit degeneratif."},{"type":"note","text":"Subdivisi Standar dari Geriatri"}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":99,"raw_title":"618.97 Geriatri, Geriatrik, Gerontik"}]'::jsonb,
            99,
            'Geriatri: ilmu kedokteran yang mempelajari tentang penyakit pada orang lanjut usia.
Keperawatan pada orang lanjut usia, keperawatan pada orang usia lanjut, keperawatan pada manula dan lansia masuk ke kelas ini.
Begitu juga penyakit degeneratif.
Subdivisi Standar dari Geriatri'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '618.921 - 618.929'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '618.921 - 618.929',
            'Penyakit Tertentu pada Pediatri',
            NULL,
            '618.921 - 618.929 Penyakit Tertentu pada Pediatri',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '618' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'number_range',
            'verified',
            'pending',
            TRUE,
            FALSE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"},{"type":"note","text":"Penyakit pada bayi dan anak-anak masuk ke kelas ini."},{"type":"note","text":"Tambahkan pada nomor dasar 618.92 dengan mengikuti angka 616 dalam 616.1 - 616.9."},{"type":"example","text":"Contoh: penyakit jantung pada anak 618.9212 (bukan 618.9261612)."}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":98,"raw_title":"618.921 - 618.929 Penyakit Tertentu pada Pediatri"}]'::jsonb,
            98,
            'Penyakit pada bayi dan anak-anak masuk ke kelas ini.
Tambahkan pada nomor dasar 618.92 dengan mengikuti angka 616 dalam 616.1 - 616.9.
Contoh: penyakit jantung pada anak 618.9212 (bukan 618.9261612).'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '618.9761 - 618.9769'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '618.9761 - 618.9769',
            'Penyakit Tertentu pada Geriatri',
            NULL,
            '618.9761 - 618.9769 Penyakit Tertentu pada Geriatri',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '618' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'number_range',
            'verified',
            'pending',
            TRUE,
            FALSE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"},{"type":"note","text":"Penyakit pada orang lanjut usia masuk ke kelas ini."},{"type":"note","text":"Tambahkan pada nomor dasar 618.976 dengan mengikuti angka 616 dalam 616.1 - 616.9."},{"type":"example","text":"Contoh: gangguan mental pada orang usia lanjut 618.97689 (bukan 618.97661689)."}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":100,"raw_title":"618.9761 - 618.9769 Penyakit Tertentu pada Geriatri"}]'::jsonb,
            100,
            'Penyakit pada orang lanjut usia masuk ke kelas ini.
Tambahkan pada nomor dasar 618.976 dengan mengikuti angka 616 dalam 616.1 - 616.9.
Contoh: gangguan mental pada orang usia lanjut 618.97689 (bukan 618.97661689).'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '618.11'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '618.11',
            'Penyakit pada Ovarium',
            NULL,
            '618.11 Penyakit pada Ovarium',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '618.1' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"},{"type":"note","text":"Penyakit pada indung telur masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":92,"raw_title":"618.11 Penyakit pada Ovarium"}]'::jsonb,
            92,
            'Penyakit pada indung telur masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '618.12'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '618.12',
            'Penyakit pada Saluran Indung Telur',
            NULL,
            '618.12 Penyakit pada Saluran Indung Telur',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '618.1' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":92,"raw_title":"618.12 Penyakit pada Saluran Indung Telur"}]'::jsonb,
            92,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '618.14'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '618.14',
            'Penyakit pada Rahim dan Mulut Rahim',
            NULL,
            '618.14 Penyakit pada Rahim dan Mulut Rahim',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '618.1' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"},{"type":"note","text":"Infeksi rahim, endometritis, malformasi, histerektomi masuk ke kelas ini."},{"type":"note","text":"Begitu juga kanker serviks."}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":92,"raw_title":"618.14 Penyakit pada Rahim dan Mulut Rahim"}]'::jsonb,
            92,
            'Infeksi rahim, endometritis, malformasi, histerektomi masuk ke kelas ini.
Begitu juga kanker serviks.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '618.15'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '618.15',
            'Penyakit pada Vagina',
            NULL,
            '618.15 Penyakit pada Vagina',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '618.1' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"},{"type":"note","text":"Leukorea, fluor albus masuk ke kelas ini."},{"type":"note","text":"Begitu juga keputihan."}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":93,"raw_title":"618.15 Penyakit pada Vagina"}]'::jsonb,
            93,
            'Leukorea, fluor albus masuk ke kelas ini.
Begitu juga keputihan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '618.16'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '618.16',
            'Penyakit pada Vulva',
            NULL,
            '618.16 Penyakit pada Vulva',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '618.1' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":93,"raw_title":"618.16 Penyakit pada Vulva"}]'::jsonb,
            93,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '618.17'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '618.17',
            'Gangguan Seksual pada Wanita',
            NULL,
            '618.17 Gangguan Seksual pada Wanita',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '618.1' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"},{"type":"note","text":"Gangguan menstruasi, gangguan menopause, gangguan kesuburan masuk ke kelas ini."},{"type":"note","text":"Begitu juga amenore, dismenore, menoragia, oligomenore, sindrom pramenstruasi/sindrom prahaid."}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":93,"raw_title":"618.17 Gangguan Seksual pada Wanita"}]'::jsonb,
            93,
            'Gangguan menstruasi, gangguan menopause, gangguan kesuburan masuk ke kelas ini.
Begitu juga amenore, dismenore, menoragia, oligomenore, sindrom pramenstruasi/sindrom prahaid.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '618.18'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '618.18',
            'Pengaturan Kelahiran',
            NULL,
            '618.18 Pengaturan Kelahiran',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '618.1' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"},{"type":"note","text":"Alat kontrasepsi, keluarga berencana masuk ke kelas ini."},{"type":"note","text":"Begitu juga sterilisasi KB, vasektomi KB, alat-alat kontrasepsi, pil kontrasepsi, penggunaan kondom."}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":93,"raw_title":"618.18 Pengaturan Kelahiran"}]'::jsonb,
            93,
            'Alat kontrasepsi, keluarga berencana masuk ke kelas ini.
Begitu juga sterilisasi KB, vasektomi KB, alat-alat kontrasepsi, pil kontrasepsi, penggunaan kondom.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '618.19'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '618.19',
            'Penyakit pada Payudara',
            NULL,
            '618.19 Penyakit pada Payudara',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '618.1' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"},{"type":"note","text":"Karya komprehensif tentang penyakit pada payudara pria dan wanita masuk ke kelas ini."},{"type":"note","text":"Obstetri, Ilmu Kandungan, Ilmu Kebidanan"}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":93,"raw_title":"618.19 Penyakit pada Payudara"}]'::jsonb,
            93,
            'Karya komprehensif tentang penyakit pada payudara pria dan wanita masuk ke kelas ini.
Obstetri, Ilmu Kandungan, Ilmu Kebidanan'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '618.24'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '618.24',
            'Keperawatan Pra Melahirkan dan Persiapan Melahirkan',
            NULL,
            '618.24 Keperawatan Pra Melahirkan dan Persiapan Melahirkan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '618.2' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"},{"type":"note","text":"Latihan untuk ibu hamil, senam untuk ibu hamil, senam kegel masuk ke kelas ini."},{"type":"exclusion_note","text":"Jangan digunakan untuk persalinan; kelaskan di 618.4."}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":95,"raw_title":"618.24 Keperawatan Pra Melahirkan dan Persiapan Melahirkan"}]'::jsonb,
            95,
            'Latihan untuk ibu hamil, senam untuk ibu hamil, senam kegel masuk ke kelas ini.
Jangan digunakan untuk persalinan; kelaskan di 618.4.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '618.25'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '618.25',
            'Kehamilan dan Kelahiran Kembar',
            NULL,
            '618.25 Kehamilan dan Kelahiran Kembar',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '618.2' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":95,"raw_title":"618.25 Kehamilan dan Kelahiran Kembar"}]'::jsonb,
            95,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '618.31'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '618.31',
            'Kehamilan di Luar Kandungan',
            NULL,
            '618.31 Kehamilan di Luar Kandungan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '618.3' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"},{"type":"note","text":"Kehamilan andominal, kehamilan tubal masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":95,"raw_title":"618.31 Kehamilan di Luar Kandungan"}]'::jsonb,
            95,
            'Kehamilan andominal, kehamilan tubal masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '618.32'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '618.32',
            'Gangguan Janin, Perinatologi',
            NULL,
            '618.32 Gangguan Janin, Perinatologi',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '618.3' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"},{"type":"note","text":"Perinatologi: bidang medis yang berhubungan dengan perawatan dan pengobatan ibu dan bayi pada sebelum, sewaktu, serta sesudah"},{"type":"note","text":"melahirkan."},{"type":"note","text":"Pengobatan perinatal masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":95,"raw_title":"618.32 Gangguan Janin, Perinatologi"}]'::jsonb,
            95,
            'Perinatologi: bidang medis yang berhubungan dengan perawatan dan pengobatan ibu dan bayi pada sebelum, sewaktu, serta sesudah
melahirkan.
Pengobatan perinatal masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '618.34'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '618.34',
            'Penyakit pada Plasenta dan Air Ketuban',
            NULL,
            '618.34 Penyakit pada Plasenta dan Air Ketuban',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '618.3' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":95,"raw_title":"618.34 Penyakit pada Plasenta dan Air Ketuban"}]'::jsonb,
            95,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '618.39'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '618.39',
            'Keguguran dan Kelahiran Prematur',
            NULL,
            '618.39 Keguguran dan Kelahiran Prematur',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '618.3' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":95,"raw_title":"618.39 Keguguran dan Kelahiran Prematur"}]'::jsonb,
            95,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '618.71'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '618.71',
            'Penyakit pada Laktasi',
            NULL,
            '618.71 Penyakit pada Laktasi',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '618.7' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":96,"raw_title":"618.71 Penyakit pada Laktasi"}]'::jsonb,
            96,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '618.74'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '618.74',
            'Kelahiran dengan Keracunan Darah',
            NULL,
            '618.74 Kelahiran dengan Keracunan Darah',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '618.7' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":96,"raw_title":"618.74 Kelahiran dengan Keracunan Darah"}]'::jsonb,
            96,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '618.75'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '618.75',
            'Eklamsia, Kehamilan dengan Tekanan Darah Tinggi, Kelahiran dengan Tekanan Darah Tinggi',
            NULL,
            '618.75 Eklamsia, Kehamilan dengan Tekanan Darah Tinggi, Kelahiran dengan Tekanan Darah Tinggi',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '618.7' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":96,"raw_title":"618.75 Eklamsia, Kehamilan dengan Tekanan Darah Tinggi, Kelahiran dengan Tekanan Darah Tinggi"}]'::jsonb,
            96,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '618.76'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '618.76',
            'Kelahiran dengan Gangguan Jiwa',
            NULL,
            '618.76 Kelahiran dengan Gangguan Jiwa',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '618.7' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"},{"type":"note","text":"Depresi setelah melahirkan masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":96,"raw_title":"618.76 Kelahiran dengan Gangguan Jiwa"}]'::jsonb,
            96,
            'Depresi setelah melahirkan masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '618.79'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '618.79',
            'Kematian Ibu pada saat Melahirkan',
            NULL,
            '618.79 Kematian Ibu pada saat Melahirkan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '618.7' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":96,"raw_title":"618.79 Kematian Ibu pada saat Melahirkan"}]'::jsonb,
            96,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '618.82'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '618.82',
            'Versi dan Ekstraksi',
            NULL,
            '618.82 Versi dan Ekstraksi',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '618.8' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"},{"type":"note","text":"Kelahiran dengan vacuum masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":96,"raw_title":"618.82 Versi dan Ekstraksi"}]'::jsonb,
            96,
            'Kelahiran dengan vacuum masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '618.83'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '618.83',
            'Embriotomi dan Kraniotomi',
            NULL,
            '618.83 Embriotomi dan Kraniotomi',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '618.8' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"},{"type":"note","text":"Embriotomi: pembunuhan embrio."},{"type":"note","text":"Kraniotomi: pemecahan kepala bayi yang mati pada saat kelahiran."}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":96,"raw_title":"618.83 Embriotomi dan Kraniotomi"}]'::jsonb,
            96,
            'Embriotomi: pembunuhan embrio.
Kraniotomi: pemecahan kepala bayi yang mati pada saat kelahiran.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '618.85'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '618.85',
            'Bedah Kebidanan Minor',
            NULL,
            '618.85 Bedah Kebidanan Minor',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '618.8' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"},{"type":"note","text":"Episiotomi, simfisiotomi, vaginiperineotomi masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":97,"raw_title":"618.85 Bedah Kebidanan Minor"}]'::jsonb,
            97,
            'Episiotomi, simfisiotomi, vaginiperineotomi masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '618.86'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '618.86',
            'Bedah Caesar, Operasi Caesar',
            NULL,
            '618.86 Bedah Caesar, Operasi Caesar',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '618.8' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":97,"raw_title":"618.86 Bedah Caesar, Operasi Caesar"}]'::jsonb,
            97,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '618.87'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '618.87',
            'Operasi Pengangkatan Janin',
            NULL,
            '618.87 Operasi Pengangkatan Janin',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '618.8' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":97,"raw_title":"618.87 Operasi Pengangkatan Janin"}]'::jsonb,
            97,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '618.88'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '618.88',
            'Bedah Aborsi',
            NULL,
            '618.88 Bedah Aborsi',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '618.8' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"},{"type":"note","text":"Pediatri"}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":97,"raw_title":"618.88 Bedah Aborsi"}]'::jsonb,
            97,
            'Pediatri'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '618.145'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '618.145',
            'Bedah pada Rahim',
            NULL,
            '618.145 Bedah pada Rahim',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '618.14' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"},{"type":"exclusion_note","text":"Jangan digunakan untuk bedah kebidanan; kelaskan di 618.8."}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":93,"raw_title":"618.145 Bedah pada Rahim"}]'::jsonb,
            93,
            'Jangan digunakan untuk bedah kebidanan; kelaskan di 618.8.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '618.978'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '618.978',
            'Ginekologi Geriatri, Geriatri Ginekologi',
            NULL,
            '618.978 Ginekologi Geriatri, Geriatri Ginekologi',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '618.97' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"},{"type":"note","text":"Ginekologi wanita usia lanjut, ginekologi wanita lanjut usia masuk ke kelas ini."},{"type":"note","text":"Begitu juga hamil di usia tua, kehamilan usia lanjut."}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":100,"raw_title":"618.978 Ginekologi Geriatri, Geriatri Ginekologi"}]'::jsonb,
            100,
            'Ginekologi wanita usia lanjut, ginekologi wanita lanjut usia masuk ke kelas ini.
Begitu juga hamil di usia tua, kehamilan usia lanjut.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '618.1001'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '618.1001',
            'Filsafat dan Teori Ginekologi',
            NULL,
            '618.1001 Filsafat dan Teori Ginekologi',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '618.1' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":92,"raw_title":"618.1001 Filsafat dan Teori Ginekologi"}]'::jsonb,
            92,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '618.1003'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '618.1003',
            'Kamus Ginekologi, Ensiklopedia Ginekologi, Konkordans Ginekologi',
            NULL,
            '618.1003 Kamus Ginekologi, Ensiklopedia Ginekologi, Konkordans Ginekologi',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '618.1' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":92,"raw_title":"618.1003 Kamus Ginekologi, Ensiklopedia Ginekologi, Konkordans Ginekologi"}]'::jsonb,
            92,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '618.1005'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '618.1005',
            'Terbitan Berseri Ginekologi, Terbitan Berkala Ginekologi',
            NULL,
            '618.1005 Terbitan Berseri Ginekologi, Terbitan Berkala Ginekologi',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '618.1' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"},{"type":"note","text":"Majalah ginekologi, jurnal ginekologi, buletin ginekologi masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":92,"raw_title":"618.1005 Terbitan Berseri Ginekologi, Terbitan Berkala Ginekologi"}]'::jsonb,
            92,
            'Majalah ginekologi, jurnal ginekologi, buletin ginekologi masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '618.1007'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '618.1007',
            'Pendidikan Ginekologi, Pelatihan Ginekologi',
            NULL,
            '618.1007 Pendidikan Ginekologi, Pelatihan Ginekologi',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '618.1' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":92,"raw_title":"618.1007 Pendidikan Ginekologi, Pelatihan Ginekologi"}]'::jsonb,
            92,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '618.2001'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '618.2001',
            'Filsafat dan Teori Obstetri',
            NULL,
            '618.2001 Filsafat dan Teori Obstetri',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '618.2' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":94,"raw_title":"618.2001 Filsafat dan Teori Obstetri"}]'::jsonb,
            94,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '618.2003'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '618.2003',
            'Kamus Obstetri, Ensiklopedia Obstetri, Konkordans Obstetri',
            NULL,
            '618.2003 Kamus Obstetri, Ensiklopedia Obstetri, Konkordans Obstetri',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '618.2' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":94,"raw_title":"618.2003 Kamus Obstetri, Ensiklopedia Obstetri, Konkordans Obstetri"}]'::jsonb,
            94,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '618.2005'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '618.2005',
            'Terbitan Berseri Obstetri, Terbitan Berkala Obstetri',
            NULL,
            '618.2005 Terbitan Berseri Obstetri, Terbitan Berkala Obstetri',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '618.2' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"},{"type":"note","text":"Majalah obstetri, jurnal obstetri, buletin obstetri masuk ke kelas ini."},{"type":"note","text":"Begitu juga majalah kebidanan dan kandungan, jurnal kebidanan dan kandungan, buletin kebidanan dan kandungan."}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":94,"raw_title":"618.2005 Terbitan Berseri Obstetri, Terbitan Berkala Obstetri"}]'::jsonb,
            94,
            'Majalah obstetri, jurnal obstetri, buletin obstetri masuk ke kelas ini.
Begitu juga majalah kebidanan dan kandungan, jurnal kebidanan dan kandungan, buletin kebidanan dan kandungan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '618.2006'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '618.2006',
            'Organisasi dan Manajemen Obstetri',
            NULL,
            '618.2006 Organisasi dan Manajemen Obstetri',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '618.2' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"},{"type":"note","text":"Organisasi dan manajemen kebidanan dan kandungan masuk ke kelas ini."},{"type":"note","text":"Berdasarkan instruksi Tabel 1 Edisi 23 halaman 188: tambahkan pada nomor dasar 618.20060 notasi 3 - 9 dari Tabel 2 ."},{"type":"example","text":"Contoh: Ikatan Bidan Indonesia/IBI 618.20060598."},{"type":"note","text":"Tambahkan pada nomor dasar 618.20060 notasi dari Tabel 2 Perluasan Wilayah Indonesia untuk lokasi yang lebih rinci."},{"type":"example","text":"Contoh: Ikatan Bidan Indonesia cabang Kota Semarang 618.200605982652."}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":94,"raw_title":"618.2006 Organisasi dan Manajemen Obstetri"}]'::jsonb,
            94,
            'Organisasi dan manajemen kebidanan dan kandungan masuk ke kelas ini.
Berdasarkan instruksi Tabel 1 Edisi 23 halaman 188: tambahkan pada nomor dasar 618.20060 notasi 3 - 9 dari Tabel 2 .
Contoh: Ikatan Bidan Indonesia/IBI 618.20060598.
Tambahkan pada nomor dasar 618.20060 notasi dari Tabel 2 Perluasan Wilayah Indonesia untuk lokasi yang lebih rinci.
Contoh: Ikatan Bidan Indonesia cabang Kota Semarang 618.200605982652.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '618.2007'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '618.2007',
            'Pendidikan Obstetri, Pelatihan Obstetri',
            NULL,
            '618.2007 Pendidikan Obstetri, Pelatihan Obstetri',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '618.2' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"},{"type":"note","text":"Pendidikan kebidanan dan kandungan masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":94,"raw_title":"618.2007 Pendidikan Obstetri, Pelatihan Obstetri"}]'::jsonb,
            94,
            'Pendidikan kebidanan dan kandungan masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '618.2009'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '618.2009',
            'Sejarah Obstetri, Lokasi Geografis Tertentu Obstetri',
            NULL,
            '618.2009 Sejarah Obstetri, Lokasi Geografis Tertentu Obstetri',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '618.2' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"},{"type":"note","text":"Sejarah ilmu kebidanan dan kandungan, lokasi geografis tertentu ilmu kebidanan dan kandungan masuk ke kelas ini."},{"type":"note","text":"Tambahkan notasi dari Tabel 2 atau Tabel 2 Perluasan Wilayah Indonesia apabila diperlukan."},{"type":"example","text":"Contoh: ilmu kebidanan dan kandungan di Indonesia 618.2009598, sejarah ilmu kebidanan dan kandungan di Indonesia 618.2009598."}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":94,"raw_title":"618.2009 Sejarah Obstetri, Lokasi Geografis Tertentu Obstetri"}]'::jsonb,
            94,
            'Sejarah ilmu kebidanan dan kandungan, lokasi geografis tertentu ilmu kebidanan dan kandungan masuk ke kelas ini.
Tambahkan notasi dari Tabel 2 atau Tabel 2 Perluasan Wilayah Indonesia apabila diperlukan.
Contoh: ilmu kebidanan dan kandungan di Indonesia 618.2009598, sejarah ilmu kebidanan dan kandungan di Indonesia 618.2009598.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '618.2075'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '618.2075',
            'Diagnosa Obstetri',
            NULL,
            '618.2075 Diagnosa Obstetri',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '618.2' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":95,"raw_title":"618.2075 Diagnosa Obstetri"}]'::jsonb,
            95,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '618.9201'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '618.9201',
            'Perawatan Bayi Baru Lahir, Neonatal',
            NULL,
            '618.9201 Perawatan Bayi Baru Lahir, Neonatal',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '618.92' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"},{"type":"note","text":"Neonatologi: ilmu kedokteran yang mempelajari tentang keperawatan dan perkembangan bayi yang baru lahir."},{"type":"note","text":"Neonatologi masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":98,"raw_title":"618.9201 Perawatan Bayi Baru Lahir, Neonatal"}]'::jsonb,
            98,
            'Neonatologi: ilmu kedokteran yang mempelajari tentang keperawatan dan perkembangan bayi yang baru lahir.
Neonatologi masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '618.9202'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '618.9202',
            'Bayi',
            NULL,
            '618.9202 Bayi',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '618.92' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"},{"type":"note","text":"Bayi sampai umur dua tahun masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":98,"raw_title":"618.9202 Bayi"}]'::jsonb,
            98,
            'Bayi sampai umur dua tahun masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '618.9209'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '618.9209',
            'Pengobatan Tertentu untuk Pediatri',
            NULL,
            '618.9209 Pengobatan Tertentu untuk Pediatri',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '618.92' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"},{"type":"note","text":"Pengobatan untuk bayi dan anak-anak masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":98,"raw_title":"618.9209 Pengobatan Tertentu untuk Pediatri"}]'::jsonb,
            98,
            'Pengobatan untuk bayi dan anak-anak masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '618.10072'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '618.10072',
            'Riset Penelitian Ginekologi',
            NULL,
            '618.10072 Riset Penelitian Ginekologi',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '618.1007' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"},{"type":"note","text":"Riset penelitian ginekologi masuk ke kelas ini."},{"type":"note","text":"Macam-macam Ginekologi"}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":92,"raw_title":"618.10072 Riset Penelitian Ginekologi"}]'::jsonb,
            92,
            'Riset penelitian ginekologi masuk ke kelas ini.
Macam-macam Ginekologi'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '618.20072'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '618.20072',
            'Riset Penelitian Obstetri',
            NULL,
            '618.20072 Riset Penelitian Obstetri',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '618.2007' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"},{"type":"note","text":"Riset penelitian kebidanan dan kandungan masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":94,"raw_title":"618.20072 Riset Penelitian Obstetri"}]'::jsonb,
            94,
            'Riset penelitian kebidanan dan kandungan masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '618.20092'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '618.20092',
            'Bidan',
            NULL,
            '618.20092 Bidan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '618.2009' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"},{"type":"note","text":"Macam-macam Obstetri"}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":94,"raw_title":"618.20092 Bidan"}]'::jsonb,
            94,
            'Macam-macam Obstetri'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '618.92011'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '618.92011',
            'Bayi Prematur',
            NULL,
            '618.92011 Bayi Prematur',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '618.9201' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":98,"raw_title":"618.92011 Bayi Prematur"}]'::jsonb,
            98,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '618.92026'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '618.92026',
            'Kematian Mendadak Bayi',
            NULL,
            '618.92026 Kematian Mendadak Bayi',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '618.9202' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":98,"raw_title":"618.92026 Kematian Mendadak Bayi"}]'::jsonb,
            98,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '618.920001'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '618.920001',
            'Filsafat dan Teori Pediatri',
            NULL,
            '618.920001 Filsafat dan Teori Pediatri',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '618.92' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"},{"type":"note","text":"Filsafat dan teori keperawatan bayi, keperawatan balita, keperawatan anak masuk ke kelas ini."},{"type":"note","text":"Filsafat dan teori keperawatan pada orang lanjut usia masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":97,"raw_title":"618.920001 Filsafat dan Teori Pediatri"},{"file":"Kelas 610-619.pdf","page":99,"raw_title":"618.920001 Filsafat dan Teori Geriatri"}]'::jsonb,
            97,
            'Filsafat dan teori keperawatan bayi, keperawatan balita, keperawatan anak masuk ke kelas ini.
Filsafat dan teori keperawatan pada orang lanjut usia masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '618.920003'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '618.920003',
            'Kamus Pediatri, Ensiklopedia Pediatri, Konkordans Pediatri',
            NULL,
            '618.920003 Kamus Pediatri, Ensiklopedia Pediatri, Konkordans Pediatri',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '618.92' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"},{"type":"note","text":"Kamus keperawatan bayi, keperawatan balita, keperawatan anak; ensiklopedia keperawatan bayi, keperawatan balita, keperawatan"},{"type":"note","text":"anak; konkordans keperawatan bayi, keperawatan balita, keperawatan anak masuk ke kelas ini."},{"type":"note","text":"Kamus keperawatan pada orang lanjut usia, ensiklopedia keperawatan pada orang lanjut usia, konkordans keperawatan pada orang"},{"type":"note","text":"lanjut usia masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":97,"raw_title":"618.920003 Kamus Pediatri, Ensiklopedia Pediatri, Konkordans Pediatri"},{"file":"Kelas 610-619.pdf","page":99,"raw_title":"618.920003 Kamus Geriatri, Ensiklopedia Geriatri, Konkordans Geriatri"}]'::jsonb,
            97,
            'Kamus keperawatan bayi, keperawatan balita, keperawatan anak; ensiklopedia keperawatan bayi, keperawatan balita, keperawatan
anak; konkordans keperawatan bayi, keperawatan balita, keperawatan anak masuk ke kelas ini.
Kamus keperawatan pada orang lanjut usia, ensiklopedia keperawatan pada orang lanjut usia, konkordans keperawatan pada orang
lanjut usia masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '618.920005'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '618.920005',
            'Terbitan Berseri Pediatri, Terbitan Berkala Pediatri',
            NULL,
            '618.920005 Terbitan Berseri Pediatri, Terbitan Berkala Pediatri',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '618.92' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"},{"type":"note","text":"Majalah pediatri, jurnal pediatri, buletin pediatri masuk ke kelas ini."},{"type":"note","text":"Begitu juga majalah keperawatan bayi, keperawatan balita, keperawatan anak; jurnal keperawatan bayi, keperawatan balita,"},{"type":"note","text":"keperawatan anak; buletin keperawatan bayi, keperawatan balita, keperawatan anak."},{"type":"note","text":"Majalah geriatri, jurnal geriatri, buletin geriatri masuk ke kelas ini."},{"type":"note","text":"Begitu juga majalah keperawatan pada orang lanjut usia, jurnal keperawatan pada orang lanjut usia, buletin keperawatan pada orang"},{"type":"note","text":"lanjut usia."}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":97,"raw_title":"618.920005 Terbitan Berseri Pediatri, Terbitan Berkala Pediatri"},{"file":"Kelas 610-619.pdf","page":99,"raw_title":"618.920005 Terbitan Berseri Geriatri, Terbitan Berkala Geriatri"}]'::jsonb,
            97,
            'Majalah pediatri, jurnal pediatri, buletin pediatri masuk ke kelas ini.
Begitu juga majalah keperawatan bayi, keperawatan balita, keperawatan anak; jurnal keperawatan bayi, keperawatan balita,
keperawatan anak; buletin keperawatan bayi, keperawatan balita, keperawatan anak.
Majalah geriatri, jurnal geriatri, buletin geriatri masuk ke kelas ini.
Begitu juga majalah keperawatan pada orang lanjut usia, jurnal keperawatan pada orang lanjut usia, buletin keperawatan pada orang
lanjut usia.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '618.920007'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '618.920007',
            'Pendidikan Pediatri, Pelatihan Pediatri',
            NULL,
            '618.920007 Pendidikan Pediatri, Pelatihan Pediatri',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '618.92' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"},{"type":"note","text":"Pendidikan keperawatan bayi, pendidikan keperawatan balita, pendidikan keperawatan anak, pelatihan keperawatan bayi, pelatihan"},{"type":"note","text":"keperawatan balita, pelatihan keperawatan anak masuk ke kelas ini."},{"type":"note","text":"Pendidikan keperawatan pada orang lanjut usia, pelatihan keperawatan pada orang lanjut usia masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":98,"raw_title":"618.920007 Pendidikan Pediatri, Pelatihan Pediatri"},{"file":"Kelas 610-619.pdf","page":99,"raw_title":"618.920007 Pendidikan Geriatri, Pelatihan Geriatri"}]'::jsonb,
            98,
            'Pendidikan keperawatan bayi, pendidikan keperawatan balita, pendidikan keperawatan anak, pelatihan keperawatan bayi, pelatihan
keperawatan balita, pelatihan keperawatan anak masuk ke kelas ini.
Pendidikan keperawatan pada orang lanjut usia, pelatihan keperawatan pada orang lanjut usia masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '618.9200072'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '618.9200072',
            'Riset Penelitian Pediatri',
            NULL,
            '618.9200072 Riset Penelitian Pediatri',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '618.920007' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"},{"type":"note","text":"Riset penelitian keperawatan bayi, keperawatan balita, keperawatan anak masuk ke kelas ini."},{"type":"note","text":"Macam-macam Pediatri"},{"type":"note","text":"Riset penelitian keperawatan pada orang lanjut usia masuk ke kelas ini."},{"type":"note","text":"Macam-macam Geriatri"}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":98,"raw_title":"618.9200072 Riset Penelitian Pediatri"},{"file":"Kelas 610-619.pdf","page":99,"raw_title":"618.9200072 Riset Penelitian Geriatri"}]'::jsonb,
            98,
            'Riset penelitian keperawatan bayi, keperawatan balita, keperawatan anak masuk ke kelas ini.
Macam-macam Pediatri
Riset penelitian keperawatan pada orang lanjut usia masuk ke kelas ini.
Macam-macam Geriatri'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '618.9285882'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '618.9285882',
            'Autisme pada Pediatri',
            NULL,
            '618.9285882 Autisme pada Pediatri',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '618.92' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"},{"type":"note","text":"Penyakit autis pada anak-anak masuk ke kelas ini."},{"type":"note","text":"Geriatri"}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":99,"raw_title":"618.9285882 Autisme pada Pediatri"}]'::jsonb,
            99,
            'Penyakit autis pada anak-anak masuk ke kelas ini.
Geriatri'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    RAISE NOTICE 'DDC 618–619 (Ginekologi, Pediatri & Kedokteran Hewan) Selesai: % baru dimasukkan, % dilewati.', v_inserted_count, v_skipped_count;
END $$;
