-- ====================================================================
-- Maktabah Elektronik — DDC 617 (Ilmu Bedah, Oftalmologi & Otologi) (Bagian 09 dari 24)
-- Total Entri: 126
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
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '617'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '617',
            'Bedah dan Pembedahan, Pengobatan Bagian',
            NULL,
            '617 Bedah dan Pembedahan, Pengobatan Bagian',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '610' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"},{"type":"note","text":"Karya komprehensif tentang medikal bedah, karya komprehensif tentang bedah medis masuk ke kelas ini."},{"type":"note","text":"Begitu juga ilmu bedah umum, operasi medis."},{"type":"exclusion_note","text":"Jangan digunakan untuk trauma akibat bedah, trauma akibat operasi; kelaskan di 617.21."},{"type":"exclusion_note","text":"Jangan digunakan untuk bedah dan pembedahan organ tertentu; kelaskan di 617.41 - 617.57."},{"type":"exclusion_note","text":"Jangan digunakan untuk bedah kebidanan; kelaskan di 618.8."},{"type":"note","text":"Subdivisi Standar dari Ilmu Bedah"}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":78,"raw_title":"617 Bedah dan Pembedahan, Pengobatan Bagian"}]'::jsonb,
            78,
            'Karya komprehensif tentang medikal bedah, karya komprehensif tentang bedah medis masuk ke kelas ini.
Begitu juga ilmu bedah umum, operasi medis.
Jangan digunakan untuk trauma akibat bedah, trauma akibat operasi; kelaskan di 617.21.
Jangan digunakan untuk bedah dan pembedahan organ tertentu; kelaskan di 617.41 - 617.57.
Jangan digunakan untuk bedah kebidanan; kelaskan di 618.8.
Subdivisi Standar dari Ilmu Bedah'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '617.001'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '617.001',
            'Filsafat dan Teori Ilmu Bedah',
            NULL,
            '617.001 Filsafat dan Teori Ilmu Bedah',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '617' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":78,"raw_title":"617.001 Filsafat dan Teori Ilmu Bedah"}]'::jsonb,
            78,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '617.01'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '617.01',
            'Komplikasi Bedah; Keperawatan Pra Operasi, Selama Operasi, dan Pasca Operasi',
            NULL,
            '617.01 Komplikasi Bedah; Keperawatan Pra Operasi, Selama Operasi, dan Pasca Operasi',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '617' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"},{"type":"note","text":"Keperawatan perioperatif, keperawatan pra bedah, selama bedah, dan pasca bedah masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":78,"raw_title":"617.01 Komplikasi Bedah; Keperawatan Pra Operasi, Selama Operasi, dan Pasca Operasi"}]'::jsonb,
            78,
            'Keperawatan perioperatif, keperawatan pra bedah, selama bedah, dan pasca bedah masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '617.1'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '617.1',
            'Cedera dan Luka-luka',
            NULL,
            '617.1 Cedera dan Luka-luka',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '617' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"},{"type":"note","text":"Traumatologi, pengobatan luka, karya komprehensif tentang luka masuk ke kelas ini."},{"type":"note","text":"Traumatologi: penelitian yang berkaitan dengan luka fisik atau sakit akibat luka."},{"type":"exclusion_note","text":"Jangan digunakan untuk trauma akibat cedera; kelaskan di 617.21."}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":80,"raw_title":"617.1 Cedera dan Luka-luka"}]'::jsonb,
            80,
            'Traumatologi, pengobatan luka, karya komprehensif tentang luka masuk ke kelas ini.
Traumatologi: penelitian yang berkaitan dengan luka fisik atau sakit akibat luka.
Jangan digunakan untuk trauma akibat cedera; kelaskan di 617.21.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '617.02'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '617.02',
            'Topik Tertentu tentang Ilmu Bedah',
            NULL,
            '617.02 Topik Tertentu tentang Ilmu Bedah',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '617' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":79,"raw_title":"617.02 Topik Tertentu tentang Ilmu Bedah"}]'::jsonb,
            79,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '617.2'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '617.2',
            'Akibat Cedera dan Luka',
            NULL,
            '617.2 Akibat Cedera dan Luka',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '617' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"},{"type":"note","text":"Akibat yang ditimbulkan dari cedera dan luka masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":81,"raw_title":"617.2 Akibat Cedera dan Luka"}]'::jsonb,
            81,
            'Akibat yang ditimbulkan dari cedera dan luka masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '617.003'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '617.003',
            'Kamus Ilmu Bedah, Ensiklopedia Ilmu Bedah, Konkordans Ilmu Bedah',
            NULL,
            '617.003 Kamus Ilmu Bedah, Ensiklopedia Ilmu Bedah, Konkordans Ilmu Bedah',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '617' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":78,"raw_title":"617.003 Kamus Ilmu Bedah, Ensiklopedia Ilmu Bedah, Konkordans Ilmu Bedah"}]'::jsonb,
            78,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '617.03'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '617.03',
            'Rehabillitasi Setelah Bedah',
            NULL,
            '617.03 Rehabillitasi Setelah Bedah',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '617' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"},{"type":"note","text":"Karya komprehensif tentang terapi rehabilitasi masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":79,"raw_title":"617.03 Rehabillitasi Setelah Bedah"}]'::jsonb,
            79,
            'Karya komprehensif tentang terapi rehabilitasi masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '617.4'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '617.4',
            'Pembedahan pada Sistem Tubuh',
            NULL,
            '617.4 Pembedahan pada Sistem Tubuh',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '617' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"},{"type":"note","text":"Operasi bedah pada sistem tubuh masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":81,"raw_title":"617.4 Pembedahan pada Sistem Tubuh"}]'::jsonb,
            81,
            'Operasi bedah pada sistem tubuh masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '617.005'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '617.005',
            'Terbitan Berseri Ilmu Bedah, Terbitan Berkala Ilmu Bedah',
            NULL,
            '617.005 Terbitan Berseri Ilmu Bedah, Terbitan Berkala Ilmu Bedah',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '617' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"},{"type":"note","text":"Majalah ilmu bedah, jurnal ilmu bedah, buletin ilmu bedah masuk ke kelas ini."},{"type":"note","text":"Topik Tertentu tentang Ilmu Bedah"}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":78,"raw_title":"617.005 Terbitan Berseri Ilmu Bedah, Terbitan Berkala Ilmu Bedah"}]'::jsonb,
            78,
            'Majalah ilmu bedah, jurnal ilmu bedah, buletin ilmu bedah masuk ke kelas ini.
Topik Tertentu tentang Ilmu Bedah'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '617.5'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '617.5',
            'Pengobatan Regional, Penyakit Regional, Bedah Ortopedi Regional',
            NULL,
            '617.5 Pengobatan Regional, Penyakit Regional, Bedah Ortopedi Regional',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '617' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"},{"type":"note","text":"Bedah regional masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":83,"raw_title":"617.5 Pengobatan Regional, Penyakit Regional, Bedah Ortopedi Regional"}]'::jsonb,
            83,
            'Bedah regional masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '617.06'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '617.06',
            'Terapi Nonbedah, Terapi Tanpa Bedah, Terapi Non Operasi',
            NULL,
            '617.06 Terapi Nonbedah, Terapi Tanpa Bedah, Terapi Non Operasi',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '617' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":79,"raw_title":"617.06 Terapi Nonbedah, Terapi Tanpa Bedah, Terapi Non Operasi"}]'::jsonb,
            79,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '617.6'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '617.6',
            'Kedokteran Gigi',
            NULL,
            '617.6 Kedokteran Gigi',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '617' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":86,"raw_title":"617.6 Kedokteran Gigi"}]'::jsonb,
            86,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '617.7'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '617.7',
            'Oftalmologi, Penyakit pada Mata',
            NULL,
            '617.7 Oftalmologi, Penyakit pada Mata',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '617' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"},{"type":"note","text":"Oftalmologi: ilmu kedokteran mata."},{"type":"note","text":"Oftalmologi umum masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":87,"raw_title":"617.7 Oftalmologi, Penyakit pada Mata"}]'::jsonb,
            87,
            'Oftalmologi: ilmu kedokteran mata.
Oftalmologi umum masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '617.8'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '617.8',
            'Otologi dan Audiologi',
            NULL,
            '617.8 Otologi dan Audiologi',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '617' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"},{"type":"note","text":"Otologi: ilmu kedokteran yang berhubungan dengan penyakit telinga."},{"type":"note","text":"Audiologi: ilmu kedokteran yang mempelajari pendengaran dan kelainan pendengaran."},{"type":"note","text":"Penyakit pada telinga, otitis masuk ke kelas ini."},{"type":"note","text":"Begitu juga tuli, kurang pendengaran, gangguan pendengaran, tinnitus."}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":89,"raw_title":"617.8 Otologi dan Audiologi"}]'::jsonb,
            89,
            'Otologi: ilmu kedokteran yang berhubungan dengan penyakit telinga.
Audiologi: ilmu kedokteran yang mempelajari pendengaran dan kelainan pendengaran.
Penyakit pada telinga, otitis masuk ke kelas ini.
Begitu juga tuli, kurang pendengaran, gangguan pendengaran, tinnitus.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '617.9'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '617.9',
            'Bidang Pembedahan Khusus, Ilmu Bedah Khusus',
            NULL,
            '617.9 Bidang Pembedahan Khusus, Ilmu Bedah Khusus',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '617' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"},{"type":"note","text":"Teknik bedah dan operasi, prosedur bedah dan operasi masuk ke kelas ini."},{"type":"note","text":"Begitu juga karya komprehensif peralatan bedah dan operasi."}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":90,"raw_title":"617.9 Bidang Pembedahan Khusus, Ilmu Bedah Khusus"}]'::jsonb,
            90,
            'Teknik bedah dan operasi, prosedur bedah dan operasi masuk ke kelas ini.
Begitu juga karya komprehensif peralatan bedah dan operasi.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '617.0025'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '617.0025',
            'Direktori Ilmu Bedah',
            NULL,
            '617.0025 Direktori Ilmu Bedah',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '617' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":78,"raw_title":"617.0025 Direktori Ilmu Bedah"}]'::jsonb,
            78,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '617.052'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '617.052',
            'Tindakan Pencegahan',
            NULL,
            '617.052 Tindakan Pencegahan',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '617' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":79,"raw_title":"617.052 Tindakan Pencegahan"}]'::jsonb,
            79,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '617.057'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '617.057',
            'Bedah endoskopik, Bedah Endoskopi',
            NULL,
            '617.057 Bedah endoskopik, Bedah Endoskopi',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '617' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"},{"type":"note","text":"Bedah laser masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":79,"raw_title":"617.057 Bedah endoskopik, Bedah Endoskopi"}]'::jsonb,
            79,
            'Bedah laser masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '617.058'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '617.058',
            'Bedah Laser',
            NULL,
            '617.058 Bedah Laser',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '617' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":79,"raw_title":"617.058 Bedah Laser"}]'::jsonb,
            79,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '617.059'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '617.059',
            'Bedah Operatif, Bedah Operasi',
            NULL,
            '617.059 Bedah Operatif, Bedah Operasi',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '617' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":79,"raw_title":"617.059 Bedah Operatif, Bedah Operasi"}]'::jsonb,
            79,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '617.091 - 617.099'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '617.091 - 617.099',
            'Sejarah Ilmu Bedah',
            NULL,
            '617.091 - 617.099 Sejarah Ilmu Bedah',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '617' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'number_range',
            'verified',
            'pending',
            TRUE,
            FALSE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"},{"type":"note","text":"Tambahkan nomor dasar 617.09 notasi 1 - 9 dari Tabel 2 ."},{"type":"example","text":"Contoh: sejarah ilmu bedah di India 617.0954."}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":80,"raw_title":"617.091 - 617.099 Sejarah Ilmu Bedah"}]'::jsonb,
            80,
            'Tambahkan nomor dasar 617.09 notasi 1 - 9 dari Tabel 2 .
Contoh: sejarah ilmu bedah di India 617.0954.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '617.0901 - 617.0905'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '617.0901 - 617.0905',
            'Periode Sejarah Ilmu Bedah',
            NULL,
            '617.0901 - 617.0905 Periode Sejarah Ilmu Bedah',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '617' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'number_range',
            'verified',
            'pending',
            TRUE,
            FALSE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"},{"type":"note","text":"Tambahkan nomor dasar 617.090 dengan mengikuti angka 090 notasi 0901 - 0905 dari Tabel 1 ."},{"type":"example","text":"Contoh: sejarah ilmu bedah abad 20 617.0904 (bukan 617.0900904)."}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":79,"raw_title":"617.0901 - 617.0905 Periode Sejarah Ilmu Bedah"}]'::jsonb,
            79,
            'Tambahkan nomor dasar 617.090 dengan mengikuti angka 090 notasi 0901 - 0905 dari Tabel 1 .
Contoh: sejarah ilmu bedah abad 20 617.0904 (bukan 617.0900904).'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '617.09598'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '617.09598',
            'Sejarah Ilmu Bedah di Indonesia',
            NULL,
            '617.09598 Sejarah Ilmu Bedah di Indonesia',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '617' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"},{"type":"note","text":"Tambahkan pada nomor dasar 617.09 notasi dari Tabel 2 Perluasan Wilayah Indonesia untuk lokasi yang lebih rinci."},{"type":"example","text":"Contoh: sejarah ilmu bedah di Kota Malang 617.095982822."},{"type":"note","text":"Cedera dan Luka-luka"}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":80,"raw_title":"617.09598 Sejarah Ilmu Bedah di Indonesia"}]'::jsonb,
            80,
            'Tambahkan pada nomor dasar 617.09 notasi dari Tabel 2 Perluasan Wilayah Indonesia untuk lokasi yang lebih rinci.
Contoh: sejarah ilmu bedah di Kota Malang 617.095982822.
Cedera dan Luka-luka'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '617.11'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '617.11',
            'Luka Bakar dan Luka Kebakaran',
            NULL,
            '617.11 Luka Bakar dan Luka Kebakaran',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '617.1' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":80,"raw_title":"617.11 Luka Bakar dan Luka Kebakaran"}]'::jsonb,
            80,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '617.12'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '617.12',
            'Luka Tersengat Listrik',
            NULL,
            '617.12 Luka Tersengat Listrik',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '617.1' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":80,"raw_title":"617.12 Luka Tersengat Listrik"}]'::jsonb,
            80,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '617.13'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '617.13',
            'Luka Lecet, Luka Tergores, Luka Memar, Luka Koyak',
            NULL,
            '617.13 Luka Lecet, Luka Tergores, Luka Memar, Luka Koyak',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '617.1' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":81,"raw_title":"617.13 Luka Lecet, Luka Tergores, Luka Memar, Luka Koyak"}]'::jsonb,
            81,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '617.14'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '617.14',
            'Luka Tertusuk, Luka Tusuk, Luka Akibat Tusukan',
            NULL,
            '617.14 Luka Tertusuk, Luka Tusuk, Luka Akibat Tusukan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '617.1' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":81,"raw_title":"617.14 Luka Tertusuk, Luka Tusuk, Luka Akibat Tusukan"}]'::jsonb,
            81,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '617.15'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '617.15',
            'Fraktur',
            NULL,
            '617.15 Fraktur',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '617.1' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"},{"type":"note","text":"Patah tulang, tulang retak masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":81,"raw_title":"617.15 Fraktur"}]'::jsonb,
            81,
            'Patah tulang, tulang retak masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '617.16'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '617.16',
            'Dislokasi',
            NULL,
            '617.16 Dislokasi',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '617.1' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":81,"raw_title":"617.16 Dislokasi"}]'::jsonb,
            81,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '617.17'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '617.17',
            'Keseleo dan Salah Urat',
            NULL,
            '617.17 Keseleo dan Salah Urat',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '617.1' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"},{"type":"note","text":"Cedera akibat kecapekan, cedera akibat kelebihan beban masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":81,"raw_title":"617.17 Keseleo dan Salah Urat"}]'::jsonb,
            81,
            'Cedera akibat kecapekan, cedera akibat kelebihan beban masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '617.18'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '617.18',
            'Sesak Dada',
            NULL,
            '617.18 Sesak Dada',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '617.1' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"},{"type":"note","text":"Cedera akibat tenggelam masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":81,"raw_title":"617.18 Sesak Dada"}]'::jsonb,
            81,
            'Cedera akibat tenggelam masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '617.19'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '617.19',
            'Luka Akibat Ledakan',
            NULL,
            '617.19 Luka Akibat Ledakan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '617.1' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":81,"raw_title":"617.19 Luka Akibat Ledakan"}]'::jsonb,
            81,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '617.21'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '617.21',
            'Trauma Akibat Cedera, Trauma Akibat Bedah, Trauma Akibat Operasi',
            NULL,
            '617.21 Trauma Akibat Cedera, Trauma Akibat Bedah, Trauma Akibat Operasi',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '617.2' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":81,"raw_title":"617.21 Trauma Akibat Cedera, Trauma Akibat Bedah, Trauma Akibat Operasi"}]'::jsonb,
            81,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '617.22'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '617.22',
            'Demam, Infeksi, Radang dan Peradangan Akibat Cedera',
            NULL,
            '617.22 Demam, Infeksi, Radang dan Peradangan Akibat Cedera',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '617.2' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"},{"type":"note","text":"Pembedahan pada Sistem Tubuh"}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":81,"raw_title":"617.22 Demam, Infeksi, Radang dan Peradangan Akibat Cedera"}]'::jsonb,
            81,
            'Pembedahan pada Sistem Tubuh'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '617.024'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '617.024',
            'Bedah Kecil, Bedah Minor',
            NULL,
            '617.024 Bedah Kecil, Bedah Minor',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '617.02' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":79,"raw_title":"617.024 Bedah Kecil, Bedah Minor"}]'::jsonb,
            79,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '617.026'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '617.026',
            'Bedah Gawat Darurat',
            NULL,
            '617.026 Bedah Gawat Darurat',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '617.02' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":79,"raw_title":"617.026 Bedah Gawat Darurat"}]'::jsonb,
            79,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '617.41'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '617.41',
            'Pembedahan pada Sistem Kardiovaskular',
            NULL,
            '617.41 Pembedahan pada Sistem Kardiovaskular',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '617.4' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"},{"type":"note","text":"Operasi bedah pada sistem kardiovaskular masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":82,"raw_title":"617.41 Pembedahan pada Sistem Kardiovaskular"}]'::jsonb,
            82,
            'Operasi bedah pada sistem kardiovaskular masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '617.43'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '617.43',
            'Pembedahan pada Sistem Pencernaan',
            NULL,
            '617.43 Pembedahan pada Sistem Pencernaan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '617.4' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"},{"type":"note","text":"Operasi bedah pada sistem pencernaan masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":82,"raw_title":"617.43 Pembedahan pada Sistem Pencernaan"}]'::jsonb,
            82,
            'Operasi bedah pada sistem pencernaan masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '617.44'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '617.44',
            'Pembentukan Darah, Pembedahan Sistem Endokrin',
            NULL,
            '617.44 Pembentukan Darah, Pembedahan Sistem Endokrin',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '617.4' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"},{"type":"note","text":"Operasi bedah pembentukan darah, operasi bedah sistem endokrin masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":82,"raw_title":"617.44 Pembentukan Darah, Pembedahan Sistem Endokrin"}]'::jsonb,
            82,
            'Operasi bedah pembentukan darah, operasi bedah sistem endokrin masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '617.46'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '617.46',
            'Pembedahan pada Sistem Genitalia',
            NULL,
            '617.46 Pembedahan pada Sistem Genitalia',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '617.4' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"},{"type":"note","text":"Operasi bedah pada sistem genitalia masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":82,"raw_title":"617.46 Pembedahan pada Sistem Genitalia"}]'::jsonb,
            82,
            'Operasi bedah pada sistem genitalia masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '617.47'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '617.47',
            'Pembedahan pada Sistem Muskuloskeletal, Bedah Ortopedi',
            NULL,
            '617.47 Pembedahan pada Sistem Muskuloskeletal, Bedah Ortopedi',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '617.4' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"},{"type":"note","text":"Operasi bedah pada sistem muskuloskeletal masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":83,"raw_title":"617.47 Pembedahan pada Sistem Muskuloskeletal, Bedah Ortopedi"}]'::jsonb,
            83,
            'Operasi bedah pada sistem muskuloskeletal masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '617.48'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '617.48',
            'Pembedahan pada Sistem Saraf, Bedah Neuro',
            NULL,
            '617.48 Pembedahan pada Sistem Saraf, Bedah Neuro',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '617.4' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"},{"type":"note","text":"Operasi bedah pada sistem saraf masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":83,"raw_title":"617.48 Pembedahan pada Sistem Saraf, Bedah Neuro"}]'::jsonb,
            83,
            'Operasi bedah pada sistem saraf masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '617.51'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '617.51',
            'Otolaringologi, Otorinolaringologi',
            NULL,
            '617.51 Otolaringologi, Otorinolaringologi',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '617.5' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"},{"type":"note","text":"Otolaringologi: ilmu penyakit telinga, hidung, dan tenggorokan."},{"type":"note","text":"Karya komprehensif tentang penyakit telinga, hidung, dan tenggorokan masuk ke kelas ini."},{"type":"note","text":"Begitu juga penyakit THT."}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":84,"raw_title":"617.51 Otolaringologi, Otorinolaringologi"}]'::jsonb,
            84,
            'Otolaringologi: ilmu penyakit telinga, hidung, dan tenggorokan.
Karya komprehensif tentang penyakit telinga, hidung, dan tenggorokan masuk ke kelas ini.
Begitu juga penyakit THT.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '617.52'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '617.52',
            'Pembedahan pada Wajah',
            NULL,
            '617.52 Pembedahan pada Wajah',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '617.5' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"},{"type":"note","text":"Operasi bedah pada bibir, operasi bedah pada bibir, operasi bedah pada hidung masuk ke kelas ini."},{"type":"note","text":"Begitu juga operasi bibir sumbing, operasi face off."}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":84,"raw_title":"617.52 Pembedahan pada Wajah"}]'::jsonb,
            84,
            'Operasi bedah pada bibir, operasi bedah pada bibir, operasi bedah pada hidung masuk ke kelas ini.
Begitu juga operasi bibir sumbing, operasi face off.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '617.53'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '617.53',
            'Pembedahan pada Leher',
            NULL,
            '617.53 Pembedahan pada Leher',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '617.5' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"},{"type":"note","text":"Operasi bedah pada leher masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":84,"raw_title":"617.53 Pembedahan pada Leher"}]'::jsonb,
            84,
            'Operasi bedah pada leher masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '617.54'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '617.54',
            'Pembedahan pada Sistem Respirator',
            NULL,
            '617.54 Pembedahan pada Sistem Respirator',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '617.5' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"},{"type":"note","text":"Operasi bedah pada sistem pernapasan masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":84,"raw_title":"617.54 Pembedahan pada Sistem Respirator"}]'::jsonb,
            84,
            'Operasi bedah pada sistem pernapasan masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '617.55'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '617.55',
            'Pembedahan pada Abdomen, Pembedahan pada Organ Dalam',
            NULL,
            '617.55 Pembedahan pada Abdomen, Pembedahan pada Organ Dalam',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '617.5' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"},{"type":"note","text":"Operasi bedah organ dalam masuk ke kelas ini."},{"type":"note","text":"Begitu juga kram perut."}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":84,"raw_title":"617.55 Pembedahan pada Abdomen, Pembedahan pada Organ Dalam"}]'::jsonb,
            84,
            'Operasi bedah organ dalam masuk ke kelas ini.
Begitu juga kram perut.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '617.57'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '617.57',
            'Pembedahan pada Tangan',
            NULL,
            '617.57 Pembedahan pada Tangan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '617.5' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"},{"type":"note","text":"Operasi pada tangan, lengan, dan bahu masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":85,"raw_title":"617.57 Pembedahan pada Tangan"}]'::jsonb,
            85,
            'Operasi pada tangan, lengan, dan bahu masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '617.58'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '617.58',
            'Pembedahan pada Kaki',
            NULL,
            '617.58 Pembedahan pada Kaki',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '617.5' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"},{"type":"note","text":"Operasi pada kaki dan tungkai masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":86,"raw_title":"617.58 Pembedahan pada Kaki"}]'::jsonb,
            86,
            'Operasi pada kaki dan tungkai masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '617.63'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '617.63',
            'Penyakit Gigi dan Gusi',
            NULL,
            '617.63 Penyakit Gigi dan Gusi',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '617.6' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":86,"raw_title":"617.63 Penyakit Gigi dan Gusi"}]'::jsonb,
            86,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '617.66'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '617.66',
            'Pencabutan Gigi',
            NULL,
            '617.66 Pencabutan Gigi',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '617.6' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":87,"raw_title":"617.66 Pencabutan Gigi"}]'::jsonb,
            87,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '617.67'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '617.67',
            'Karies Gigi, Pembusukan pada Gigi',
            NULL,
            '617.67 Karies Gigi, Pembusukan pada Gigi',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '617.6' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":87,"raw_title":"617.67 Karies Gigi, Pembusukan pada Gigi"}]'::jsonb,
            87,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '617.69'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '617.69',
            'Prostodontik, Pembuatan Gigi Palsu',
            NULL,
            '617.69 Prostodontik, Pembuatan Gigi Palsu',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '617.6' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"},{"type":"note","text":"Restorasi gigi masuk ke kelas ini."},{"type":"note","text":"Oftalmologi"}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":87,"raw_title":"617.69 Prostodontik, Pembuatan Gigi Palsu"}]'::jsonb,
            87,
            'Restorasi gigi masuk ke kelas ini.
Oftalmologi'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '617.71'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '617.71',
            'Pembedahan pada Mata',
            NULL,
            '617.71 Pembedahan pada Mata',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '617.7' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"},{"type":"note","text":"Operasi bedah mata masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":87,"raw_title":"617.71 Pembedahan pada Mata"}]'::jsonb,
            87,
            'Operasi bedah mata masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '617.73'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '617.73',
            'Penyakit pada Saraf Optik dan Retina',
            NULL,
            '617.73 Penyakit pada Saraf Optik dan Retina',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '617.7' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":87,"raw_title":"617.73 Penyakit pada Saraf Optik dan Retina"}]'::jsonb,
            87,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '617.74'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '617.74',
            'Penyakit pada Bola Mata',
            NULL,
            '617.74 Penyakit pada Bola Mata',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '617.7' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":88,"raw_title":"617.74 Penyakit pada Bola Mata"}]'::jsonb,
            88,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '617.75'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '617.75',
            'Gangguan Penglihatan',
            NULL,
            '617.75 Gangguan Penglihatan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '617.7' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"},{"type":"note","text":"Optometri masuk ke kelas ini."},{"type":"note","text":"Optometri: ilmu tentang pemeriksaan mata."},{"type":"note","text":"Begitu juga tes penglihatan."}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":88,"raw_title":"617.75 Gangguan Penglihatan"}]'::jsonb,
            88,
            'Optometri masuk ke kelas ini.
Optometri: ilmu tentang pemeriksaan mata.
Begitu juga tes penglihatan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '617.79'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '617.79',
            'Mata Buatan, Mata Palsu, Penggantian Organ Mata, Prostetik Oftalmologi',
            NULL,
            '617.79 Mata Buatan, Mata Palsu, Penggantian Organ Mata, Prostetik Oftalmologi',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '617.7' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"},{"type":"note","text":"Otologi dan Audiologi"}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":89,"raw_title":"617.79 Mata Buatan, Mata Palsu, Penggantian Organ Mata, Prostetik Oftalmologi"}]'::jsonb,
            89,
            'Otologi dan Audiologi'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '617.82'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '617.82',
            'Penyakit pada Daun Telinga',
            NULL,
            '617.82 Penyakit pada Daun Telinga',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '617.8' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":89,"raw_title":"617.82 Penyakit pada Daun Telinga"}]'::jsonb,
            89,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '617.83'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '617.83',
            'Penyakit pada Saluran Pendengaran',
            NULL,
            '617.83 Penyakit pada Saluran Pendengaran',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '617.8' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":89,"raw_title":"617.83 Penyakit pada Saluran Pendengaran"}]'::jsonb,
            89,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '617.84'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '617.84',
            'Penyakit pada Telinga Bagian Tengah',
            NULL,
            '617.84 Penyakit pada Telinga Bagian Tengah',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '617.8' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":89,"raw_title":"617.84 Penyakit pada Telinga Bagian Tengah"}]'::jsonb,
            89,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '617.85'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '617.85',
            'Penyakit pada Gendang Telinga',
            NULL,
            '617.85 Penyakit pada Gendang Telinga',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '617.8' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":89,"raw_title":"617.85 Penyakit pada Gendang Telinga"}]'::jsonb,
            89,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '617.88'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '617.88',
            'Penyakit pada Saraf Pendengaran',
            NULL,
            '617.88 Penyakit pada Saraf Pendengaran',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '617.8' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":89,"raw_title":"617.88 Penyakit pada Saraf Pendengaran"}]'::jsonb,
            89,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '617.89'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '617.89',
            'Pengobatan pada Penyakit Telinga',
            NULL,
            '617.89 Pengobatan pada Penyakit Telinga',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '617.8' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"},{"type":"note","text":"Alat bantu pendengaran masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":89,"raw_title":"617.89 Pengobatan pada Penyakit Telinga"}]'::jsonb,
            89,
            'Alat bantu pendengaran masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '617.91'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '617.91',
            'Operasi Bedah Umum',
            NULL,
            '617.91 Operasi Bedah Umum',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '617.9' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":90,"raw_title":"617.91 Operasi Bedah Umum"}]'::jsonb,
            90,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '617.93'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '617.93',
            'Pakaian Bedah',
            NULL,
            '617.93 Pakaian Bedah',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '617.9' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"},{"type":"note","text":"Perban, pembalut, bidai masuk ke kelas ini."},{"type":"note","text":"Begitu juga ilmu balut membalut."}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":90,"raw_title":"617.93 Pakaian Bedah"}]'::jsonb,
            90,
            'Perban, pembalut, bidai masuk ke kelas ini.
Begitu juga ilmu balut membalut.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '617.96'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '617.96',
            'Anestesiologi, Anestesi',
            NULL,
            '617.96 Anestesiologi, Anestesi',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '617.9' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"},{"type":"note","text":"Bius dan pembiusan masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":90,"raw_title":"617.96 Anestesiologi, Anestesi"}]'::jsonb,
            90,
            'Bius dan pembiusan masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '617.97'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '617.97',
            'Bedah Geriatri, Bedah pada Lanjut Usia',
            NULL,
            '617.97 Bedah Geriatri, Bedah pada Lanjut Usia',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '617.9' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"},{"type":"exclusion_note","text":"Jangan digunakan untuk geriatri; kelaskan di 618.97."}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":91,"raw_title":"617.97 Bedah Geriatri, Bedah pada Lanjut Usia"}]'::jsonb,
            91,
            'Jangan digunakan untuk geriatri; kelaskan di 618.97.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '617.98'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '617.98',
            'Bedah Pediatri, Bedah pada Anak-anak, Bedah pada Bayi',
            NULL,
            '617.98 Bedah Pediatri, Bedah pada Anak-anak, Bedah pada Bayi',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '617.9' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"},{"type":"exclusion_note","text":"Jangan digunakan untuk pediatri; kelaskan di 618.92."}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":91,"raw_title":"617.98 Bedah Pediatri, Bedah pada Anak-anak, Bedah pada Bayi"}]'::jsonb,
            91,
            'Jangan digunakan untuk pediatri; kelaskan di 618.92.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '617.99'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '617.99',
            'Bedah Militer, Bedah pada Kemiliteran',
            NULL,
            '617.99 Bedah Militer, Bedah pada Kemiliteran',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '617.9' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"},{"type":"note","text":"Ginekologi, Obstetri, Pediatri, Geriatri"}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":91,"raw_title":"617.99 Bedah Militer, Bedah pada Kemiliteran"}]'::jsonb,
            91,
            'Ginekologi, Obstetri, Pediatri, Geriatri'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '617.145'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '617.145',
            'Luka Tembak',
            NULL,
            '617.145 Luka Tembak',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '617.14' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":81,"raw_title":"617.145 Luka Tembak"}]'::jsonb,
            81,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '617.0231'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '617.0231',
            'Perawat Bedah, Keperawatan Medikal Bedah',
            NULL,
            '617.0231 Perawat Bedah, Keperawatan Medikal Bedah',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '617.02' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":79,"raw_title":"617.0231 Perawat Bedah, Keperawatan Medikal Bedah"}]'::jsonb,
            79,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '617.0232'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '617.0232',
            'Ahli Bedah',
            NULL,
            '617.0232 Ahli Bedah',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '617.02' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"},{"type":"note","text":"Dokter bedah masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":79,"raw_title":"617.0232 Ahli Bedah"}]'::jsonb,
            79,
            'Dokter bedah masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '617.412'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '617.412',
            'Pembedahan pada Jantung',
            NULL,
            '617.412 Pembedahan pada Jantung',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '617.41' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"},{"type":"note","text":"Operasi bedah jantung masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":82,"raw_title":"617.412 Pembedahan pada Jantung"}]'::jsonb,
            82,
            'Operasi bedah jantung masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '617.413'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '617.413',
            'Pembedahan pada Arteri',
            NULL,
            '617.413 Pembedahan pada Arteri',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '617.41' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"},{"type":"note","text":"Operasi bedah pembuluh nadi masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":82,"raw_title":"617.413 Pembedahan pada Arteri"}]'::jsonb,
            82,
            'Operasi bedah pembuluh nadi masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '617.414'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '617.414',
            'Pembedahan pada Pembuluh Vena',
            NULL,
            '617.414 Pembedahan pada Pembuluh Vena',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '617.41' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"},{"type":"note","text":"Operasi bedah pembuluh vena masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":82,"raw_title":"617.414 Pembedahan pada Pembuluh Vena"}]'::jsonb,
            82,
            'Operasi bedah pembuluh vena masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '617.415'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '617.415',
            'Pembedahan pada Pembuluh Kapiler',
            NULL,
            '617.415 Pembedahan pada Pembuluh Kapiler',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '617.41' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"},{"type":"note","text":"Operasi bedah pembuluh kapiler masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":82,"raw_title":"617.415 Pembedahan pada Pembuluh Kapiler"}]'::jsonb,
            82,
            'Operasi bedah pembuluh kapiler masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '617.461'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '617.461',
            'Pembedahan pada Organ Urinari',
            NULL,
            '617.461 Pembedahan pada Organ Urinari',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '617.46' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"},{"type":"note","text":"Operasi bedah pada saluran kencing masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":82,"raw_title":"617.461 Pembedahan pada Organ Urinari"}]'::jsonb,
            82,
            'Operasi bedah pada saluran kencing masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '617.463'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '617.463',
            'Sirkumsisi, Vasektomi',
            NULL,
            '617.463 Sirkumsisi, Vasektomi',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '617.46' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"},{"type":"note","text":"Sunat, khitan masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":83,"raw_title":"617.463 Sirkumsisi, Vasektomi"}]'::jsonb,
            83,
            'Sunat, khitan masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '617.471'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '617.471',
            'Pembedahan pada Tulang',
            NULL,
            '617.471 Pembedahan pada Tulang',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '617.47' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"},{"type":"note","text":"Operasi bedah tulang masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":83,"raw_title":"617.471 Pembedahan pada Tulang"}]'::jsonb,
            83,
            'Operasi bedah tulang masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '617.472'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '617.472',
            'Pembedahan pada Sendi',
            NULL,
            '617.472 Pembedahan pada Sendi',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '617.47' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"},{"type":"note","text":"Operasi bedah sendi masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":83,"raw_title":"617.472 Pembedahan pada Sendi"}]'::jsonb,
            83,
            'Operasi bedah sendi masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '617.473'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '617.473',
            'Pembedahan pada Otot',
            NULL,
            '617.473 Pembedahan pada Otot',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '617.47' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"},{"type":"note","text":"Operasi bedah otot masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":83,"raw_title":"617.473 Pembedahan pada Otot"}]'::jsonb,
            83,
            'Operasi bedah otot masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '617.477'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '617.477',
            'Pembedahan pada Sistem Integumen',
            NULL,
            '617.477 Pembedahan pada Sistem Integumen',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '617.47' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"},{"type":"note","text":"Operasi bedah kulit, kuku, dan rambut masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":83,"raw_title":"617.477 Pembedahan pada Sistem Integumen"}]'::jsonb,
            83,
            'Operasi bedah kulit, kuku, dan rambut masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '617.481'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '617.481',
            'Pembedahan pada Otak',
            NULL,
            '617.481 Pembedahan pada Otak',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '617.48' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"},{"type":"note","text":"Operasi bedah otak masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":83,"raw_title":"617.481 Pembedahan pada Otak"}]'::jsonb,
            83,
            'Operasi bedah otak masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '617.514'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '617.514',
            'Pembedahan pada Tempurung Kepala',
            NULL,
            '617.514 Pembedahan pada Tempurung Kepala',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '617.51' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"},{"type":"note","text":"Bedah tempurung kepala masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":84,"raw_title":"617.514 Pembedahan pada Tempurung Kepala"}]'::jsonb,
            84,
            'Bedah tempurung kepala masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '617.542'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '617.542',
            'Pembedahan pada Paru-paru',
            NULL,
            '617.542 Pembedahan pada Paru-paru',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '617.54' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"},{"type":"note","text":"Operasi bedah paru-paru masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":84,"raw_title":"617.542 Pembedahan pada Paru-paru"}]'::jsonb,
            84,
            'Operasi bedah paru-paru masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '617.553'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '617.553',
            'Pembedahan pada Perut',
            NULL,
            '617.553 Pembedahan pada Perut',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '617.55' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"},{"type":"note","text":"Operasi bedah perut masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":84,"raw_title":"617.553 Pembedahan pada Perut"}]'::jsonb,
            84,
            'Operasi bedah perut masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '617.554'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '617.554',
            'Pembedahan pada Usus',
            NULL,
            '617.554 Pembedahan pada Usus',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '617.55' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"},{"type":"note","text":"Operasi bedah usus masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":85,"raw_title":"617.554 Pembedahan pada Usus"}]'::jsonb,
            85,
            'Operasi bedah usus masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '617.555'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '617.555',
            'Pembedahan pada Pembuangan dan Anus',
            NULL,
            '617.555 Pembedahan pada Pembuangan dan Anus',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '617.55' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"},{"type":"note","text":"Operasi bedah anus masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":85,"raw_title":"617.555 Pembedahan pada Pembuangan dan Anus"}]'::jsonb,
            85,
            'Operasi bedah anus masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '617.556'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '617.556',
            'Pembedahan pada Saluran Bilier dan Liver',
            NULL,
            '617.556 Pembedahan pada Saluran Bilier dan Liver',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '617.55' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"},{"type":"note","text":"Operasi bedah saluran bilier dan liver masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":85,"raw_title":"617.556 Pembedahan pada Saluran Bilier dan Liver"}]'::jsonb,
            85,
            'Operasi bedah saluran bilier dan liver masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '617.557'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '617.557',
            'Pembedahan pada Pankreas',
            NULL,
            '617.557 Pembedahan pada Pankreas',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '617.55' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"},{"type":"note","text":"Operasi bedah pankreas masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":85,"raw_title":"617.557 Pembedahan pada Pankreas"}]'::jsonb,
            85,
            'Operasi bedah pankreas masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '617.559'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '617.559',
            'Pembedahan pada Hernia',
            NULL,
            '617.559 Pembedahan pada Hernia',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '617.55' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"},{"type":"note","text":"Operasi bedah hernia masuk ke kelas ini."},{"type":"note","text":"Begitu juga herniotomi, operasi turun berok."}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":85,"raw_title":"617.559 Pembedahan pada Hernia"}]'::jsonb,
            85,
            'Operasi bedah hernia masuk ke kelas ini.
Begitu juga herniotomi, operasi turun berok.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '617.564'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '617.564',
            'Penyakit pada Punggung',
            NULL,
            '617.564 Penyakit pada Punggung',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '617.5' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"},{"type":"note","text":"Sakit punggung masuk ke kelas ini."},{"type":"note","text":"Begitu juga nyeri punggung bawah."}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":85,"raw_title":"617.564 Penyakit pada Punggung"}]'::jsonb,
            85,
            'Sakit punggung masuk ke kelas ini.
Begitu juga nyeri punggung bawah.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '617.585'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '617.585',
            'Perawatan Kaki',
            NULL,
            '617.585 Perawatan Kaki',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '617.58' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"},{"type":"note","text":"Kedokteran Gigi"}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":86,"raw_title":"617.585 Perawatan Kaki"}]'::jsonb,
            86,
            'Kedokteran Gigi'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '617.601'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '617.601',
            'Kesehatan Mulut dan Pencegahan Sakit Gigi, Kesehatan Gigi dan Mulut, Kebersihan Gigi dan Mulut',
            NULL,
            '617.601 Kesehatan Mulut dan Pencegahan Sakit Gigi, Kesehatan Gigi dan Mulut, Kebersihan Gigi dan Mulut',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '617.6' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"},{"type":"note","text":"Kesehatan gigi/keperawatan gigi masuk ke kelas ini."},{"type":"note","text":"Begitu juga gosok gigi."}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":86,"raw_title":"617.601 Kesehatan Mulut dan Pencegahan Sakit Gigi, Kesehatan Gigi dan Mulut, Kebersihan Gigi dan Mulut"}]'::jsonb,
            86,
            'Kesehatan gigi/keperawatan gigi masuk ke kelas ini.
Begitu juga gosok gigi.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '617.605'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '617.605',
            'Pembedahan pada Gigi dan Gusi',
            NULL,
            '617.605 Pembedahan pada Gigi dan Gusi',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '617.6' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"},{"type":"note","text":"Operasi bedah pada gigi dan gusi masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":86,"raw_title":"617.605 Pembedahan pada Gigi dan Gusi"}]'::jsonb,
            86,
            'Operasi bedah pada gigi dan gusi masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '617.632'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '617.632',
            'Periodontik',
            NULL,
            '617.632 Periodontik',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '617.63' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"},{"type":"note","text":"Periodontik: cabang ilmu kedokteran gigi yang mempelajari perawatan gigi dan gusi."},{"type":"note","text":"Gigi berlubang, radang gusi, periodontal, gusi berdarah, penyakit pada enamel, periodontitis masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":86,"raw_title":"617.632 Periodontik"}]'::jsonb,
            86,
            'Periodontik: cabang ilmu kedokteran gigi yang mempelajari perawatan gigi dan gusi.
Gigi berlubang, radang gusi, periodontal, gusi berdarah, penyakit pada enamel, periodontitis masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '617.643'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '617.643',
            'Ortodonsi',
            NULL,
            '617.643 Ortodonsi',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '617.6' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"},{"type":"note","text":"Ortodonsi: cabang ilmu kedokteran gigi tentang pembetulan dari ketidakwajaran letak gigi dan rahang."}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":86,"raw_title":"617.643 Ortodonsi"}]'::jsonb,
            86,
            'Ortodonsi: cabang ilmu kedokteran gigi tentang pembetulan dari ketidakwajaran letak gigi dan rahang.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '617.645'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '617.645',
            'Kedokteran Gigi Pediatri, Pedodontik, Pedodonsi',
            NULL,
            '617.645 Kedokteran Gigi Pediatri, Pedodontik, Pedodonsi',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '617.6' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"},{"type":"note","text":"Pedodonsik: cabang ilmu kedokteran gigi yang mempelajari perawatan gigi dan gusi pada anak-anak."},{"type":"exclusion_note","text":"Jangan digunakan untuk pediatri; kelaskan di 618.92."}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":86,"raw_title":"617.645 Kedokteran Gigi Pediatri, Pedodontik, Pedodonsi"}]'::jsonb,
            86,
            'Pedodonsik: cabang ilmu kedokteran gigi yang mempelajari perawatan gigi dan gusi pada anak-anak.
Jangan digunakan untuk pediatri; kelaskan di 618.92.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '617.712'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '617.712',
            'Buta dan Kebutaan',
            NULL,
            '617.712 Buta dan Kebutaan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '617.71' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"},{"type":"note","text":"Rabun, kurang penglihatan, buta sebelah masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":87,"raw_title":"617.712 Buta dan Kebutaan"}]'::jsonb,
            87,
            'Rabun, kurang penglihatan, buta sebelah masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '617.713'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '617.713',
            'Trauma pada Mata',
            NULL,
            '617.713 Trauma pada Mata',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '617.71' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"},{"type":"note","text":"Luka dan cedera pada mata masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":87,"raw_title":"617.713 Trauma pada Mata"}]'::jsonb,
            87,
            'Luka dan cedera pada mata masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '617.719'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '617.719',
            'Penyakit pada Kornea dan Sclera Mata',
            NULL,
            '617.719 Penyakit pada Kornea dan Sclera Mata',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '617.71' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":87,"raw_title":"617.719 Penyakit pada Kornea dan Sclera Mata"}]'::jsonb,
            87,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '617.732'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '617.732',
            'Penyakit pada Saraf Optik',
            NULL,
            '617.732 Penyakit pada Saraf Optik',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '617.73' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":88,"raw_title":"617.732 Penyakit pada Saraf Optik"}]'::jsonb,
            88,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '617.735'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '617.735',
            'Penyakit pada Retina',
            NULL,
            '617.735 Penyakit pada Retina',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '617.73' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":88,"raw_title":"617.735 Penyakit pada Retina"}]'::jsonb,
            88,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '617.741'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '617.741',
            'Glaukoma',
            NULL,
            '617.741 Glaukoma',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '617.74' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":88,"raw_title":"617.741 Glaukoma"}]'::jsonb,
            88,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '617.742'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '617.742',
            'Katarak',
            NULL,
            '617.742 Katarak',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '617.74' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":88,"raw_title":"617.742 Katarak"}]'::jsonb,
            88,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '617.752'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '617.752',
            'Penggunaan Alat Bantu Penglihatan',
            NULL,
            '617.752 Penggunaan Alat Bantu Penglihatan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '617.75' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"},{"type":"note","text":"Penggunaan kaca mata, lensa kontak, soft lenses masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":88,"raw_title":"617.752 Penggunaan Alat Bantu Penglihatan"}]'::jsonb,
            88,
            'Penggunaan kaca mata, lensa kontak, soft lenses masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '617.755'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '617.755',
            'Gangguan Refraksi',
            NULL,
            '617.755 Gangguan Refraksi',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '617.75' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"},{"type":"note","text":"Astigmatisme, hiperopia/rabun dekat, hipermetropi/rabun dekat, miopi/rabun jauh, presbiopia/mata tua masuk ke kelas ini."},{"type":"note","text":"Begitu juga silinder, mata minus, mata plus."}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":88,"raw_title":"617.755 Gangguan Refraksi"}]'::jsonb,
            88,
            'Astigmatisme, hiperopia/rabun dekat, hipermetropi/rabun dekat, miopi/rabun jauh, presbiopia/mata tua masuk ke kelas ini.
Begitu juga silinder, mata minus, mata plus.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '617.759'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '617.759',
            'Buta Warna',
            NULL,
            '617.759 Buta Warna',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '617.75' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":88,"raw_title":"617.759 Buta Warna"}]'::jsonb,
            88,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '617.762'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '617.762',
            'Penyakit pada Otot Okular Mata',
            NULL,
            '617.762 Penyakit pada Otot Okular Mata',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '617.7' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"},{"type":"note","text":"Ketidakseimbangan binokular, penglihatan ganda, mata juling, orthoptik masuk ke kelas ini."},{"type":"note","text":"Orthoptik: ilmu tentang kelainan pada mata dan pengobatan menggunakan metode latihan tanpa pembedahan."}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":88,"raw_title":"617.762 Penyakit pada Otot Okular Mata"}]'::jsonb,
            88,
            'Ketidakseimbangan binokular, penglihatan ganda, mata juling, orthoptik masuk ke kelas ini.
Orthoptik: ilmu tentang kelainan pada mata dan pengobatan menggunakan metode latihan tanpa pembedahan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '617.764'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '617.764',
            'Penyakit pada Kelenjar Air Mata',
            NULL,
            '617.764 Penyakit pada Kelenjar Air Mata',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '617.7' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":89,"raw_title":"617.764 Penyakit pada Kelenjar Air Mata"}]'::jsonb,
            89,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '617.771'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '617.771',
            'Penyakit pada Kelopak Mata',
            NULL,
            '617.771 Penyakit pada Kelopak Mata',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '617.7' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":89,"raw_title":"617.771 Penyakit pada Kelopak Mata"}]'::jsonb,
            89,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '617.772'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '617.772',
            'Trakoma, Trakom',
            NULL,
            '617.772 Trakoma, Trakom',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '617.7' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":89,"raw_title":"617.772 Trakoma, Trakom"}]'::jsonb,
            89,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '617.773'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '617.773',
            'Konjungtivitis, Radang Selaput Mata, Mata Merah',
            NULL,
            '617.773 Konjungtivitis, Radang Selaput Mata, Mata Merah',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '617.7' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":89,"raw_title":"617.773 Konjungtivitis, Radang Selaput Mata, Mata Merah"}]'::jsonb,
            89,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '617.917'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '617.917',
            'Ruang Operasi, Ruang Bedah',
            NULL,
            '617.917 Ruang Operasi, Ruang Bedah',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '617.91' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":90,"raw_title":"617.917 Ruang Operasi, Ruang Bedah"}]'::jsonb,
            90,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '617.952'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '617.952',
            'Bedah Plastik',
            NULL,
            '617.952 Bedah Plastik',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '617.9' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"},{"type":"note","text":"Operasi plastik masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":90,"raw_title":"617.952 Bedah Plastik"}]'::jsonb,
            90,
            'Operasi plastik masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '617.954'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '617.954',
            'Transplantasi Jaringan dan Transplantasi Organ',
            NULL,
            '617.954 Transplantasi Jaringan dan Transplantasi Organ',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '617.9' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"},{"type":"note","text":"Donor jaringan, donor organ masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":90,"raw_title":"617.954 Transplantasi Jaringan dan Transplantasi Organ"}]'::jsonb,
            90,
            'Donor jaringan, donor organ masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '617.956'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '617.956',
            'Implantasi Jaringan Buatan dan Implantasi Organ',
            NULL,
            '617.956 Implantasi Jaringan Buatan dan Implantasi Organ',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '617.9' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"},{"type":"note","text":"Cangkok jaringan, cangkok organ masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":90,"raw_title":"617.956 Implantasi Jaringan Buatan dan Implantasi Organ"}]'::jsonb,
            90,
            'Cangkok jaringan, cangkok organ masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '617.966'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '617.966',
            'Anestesi Lokal',
            NULL,
            '617.966 Anestesi Lokal',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '617.96' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"},{"type":"note","text":"Pembiusan lokal masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":90,"raw_title":"617.966 Anestesi Lokal"}]'::jsonb,
            90,
            'Pembiusan lokal masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '617.1027'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '617.1027',
            'Cedera Olahraga, Kecelakaan Olahraga',
            NULL,
            '617.1027 Cedera Olahraga, Kecelakaan Olahraga',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '617.1' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"},{"type":"note","text":"Kedokteran olahraga masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":80,"raw_title":"617.1027 Cedera Olahraga, Kecelakaan Olahraga"}]'::jsonb,
            80,
            'Kedokteran olahraga masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '617.1028'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '617.1028',
            'Cedera Benturan',
            NULL,
            '617.1028 Cedera Benturan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '617.1' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"},{"type":"note","text":"Cedera karena kecelakaan lalu lintas masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":80,"raw_title":"617.1028 Cedera Benturan"}]'::jsonb,
            80,
            'Cedera karena kecelakaan lalu lintas masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '617.5545'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '617.5545',
            'Apendiktomi, Operasi Usus Buntu',
            NULL,
            '617.5545 Apendiktomi, Operasi Usus Buntu',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '617.554' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":85,"raw_title":"617.5545 Apendiktomi, Operasi Usus Buntu"}]'::jsonb,
            85,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '617.5562'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '617.5562',
            'Pembedahan pada Liver',
            NULL,
            '617.5562 Pembedahan pada Liver',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '617.556' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"},{"type":"note","text":"Operasi bedah liver masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":85,"raw_title":"617.5562 Pembedahan pada Liver"}]'::jsonb,
            85,
            'Operasi bedah liver masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '617.6342'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '617.6342',
            'Endodontik',
            NULL,
            '617.6342 Endodontik',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '617.63' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"},{"type":"note","text":"Perawatan pulpa gigi masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":86,"raw_title":"617.6342 Endodontik"}]'::jsonb,
            86,
            'Perawatan pulpa gigi masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '617.10262'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '617.10262',
            'Pertolongan Pertama pada Kecelakaan, P3K',
            NULL,
            '617.10262 Pertolongan Pertama pada Kecelakaan, P3K',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '617.1' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":80,"raw_title":"617.10262 Pertolongan Pertama pada Kecelakaan, P3K"}]'::jsonb,
            80,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    RAISE NOTICE 'DDC 617 (Ilmu Bedah, Oftalmologi & Otologi) Selesai: % baru dimasukkan, % dilewati.', v_inserted_count, v_skipped_count;
END $$;
