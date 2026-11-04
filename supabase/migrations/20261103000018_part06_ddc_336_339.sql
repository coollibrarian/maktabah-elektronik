-- ====================================================================
-- Maktabah Elektronik — DDC 336–339 (Keuangan Publik, Produksi & Makroekonomi) (Bagian 06 dari 16)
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
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '336'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '336',
            'Keuangan Negara',
            NULL,
            '336 Keuangan Negara',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '330' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Ekonomi"},{"type":"note","text":"Karya interdisipliner tentang keuangan negara dan administrasi keuangan pemerintah masuk ke kelas ini."},{"type":"note","text":"Begitu juga hubungan fiskal antarpemerintahan."},{"type":"note","text":"Begitu juga otoritas jasa keuangan/OJK."}]'::jsonb,
            '[{"file":"Kelas 330-339.pdf","page":28,"raw_title":"336 Keuangan Negara"}]'::jsonb,
            28,
            'Karya interdisipliner tentang keuangan negara dan administrasi keuangan pemerintah masuk ke kelas ini.
Begitu juga hubungan fiskal antarpemerintahan.
Begitu juga otoritas jasa keuangan/OJK.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '337'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '337',
            'Ekonomi Internasional',
            NULL,
            '337 Ekonomi Internasional',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '330' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Ekonomi"},{"type":"note","text":"Karya komprehensif tentang perencanaan ekonomi internasional masuk ke kelas ini."},{"type":"note","text":"Begitu juga karya komprehensif tentang hubungan ekonomi internasional dan kerjasama ekonomi internasional."}]'::jsonb,
            '[{"file":"Kelas 330-339.pdf","page":34,"raw_title":"337 Ekonomi Internasional"}]'::jsonb,
            34,
            'Karya komprehensif tentang perencanaan ekonomi internasional masuk ke kelas ini.
Begitu juga karya komprehensif tentang hubungan ekonomi internasional dan kerjasama ekonomi internasional.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '338'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '338',
            'Produksi, Ekonomi Industri',
            NULL,
            '338 Produksi, Ekonomi Industri',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '330' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Ekonomi"},{"type":"note","text":"Karya interdisipliner tentang industri dan produksi masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 330-339.pdf","page":35,"raw_title":"338 Produksi, Ekonomi Industri"}]'::jsonb,
            35,
            'Karya interdisipliner tentang industri dan produksi masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '339'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '339',
            'Makroekonomi dan Topik yang Berkaitan',
            NULL,
            '339 Makroekonomi dan Topik yang Berkaitan',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '330' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Ekonomi"},{"type":"note","text":"Ekonomi makro masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 330-339.pdf","page":40,"raw_title":"339 Makroekonomi dan Topik yang Berkaitan"}]'::jsonb,
            40,
            'Ekonomi makro masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '336.001'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '336.001',
            'Filsafat dan Teori Keuangan Negara',
            NULL,
            '336.001 Filsafat dan Teori Keuangan Negara',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '336' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Ekonomi"}]'::jsonb,
            '[{"file":"Kelas 330-339.pdf","page":28,"raw_title":"336.001 Filsafat dan Teori Keuangan Negara"}]'::jsonb,
            28,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '336.01'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '336.01',
            'Keuangan Negara pada Tingkat Pemerintahan Tertentu',
            NULL,
            '336.01 Keuangan Negara pada Tingkat Pemerintahan Tertentu',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '336' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Ekonomi"},{"type":"exclusion_note","text":"Jangan digunakan untuk keuangan negara di tingkat nasional; kelaskan di 336.4 - 336.9."}]'::jsonb,
            '[{"file":"Kelas 330-339.pdf","page":29,"raw_title":"336.01 Keuangan Negara pada Tingkat Pemerintahan Tertentu"}]'::jsonb,
            29,
            'Jangan digunakan untuk keuangan negara di tingkat nasional; kelaskan di 336.4 - 336.9.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '336.1'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '336.1',
            'Pendapatan Negara Bukan Pajak, Penghasilan Negara Bukan Pajak',
            NULL,
            '336.1 Pendapatan Negara Bukan Pajak, Penghasilan Negara Bukan Pajak',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '336' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Ekonomi"},{"type":"note","text":"Pendapatan negara non pajak, penghasilan negara non pajak masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 330-339.pdf","page":31,"raw_title":"336.1 Pendapatan Negara Bukan Pajak, Penghasilan Negara Bukan Pajak"}]'::jsonb,
            31,
            'Pendapatan negara non pajak, penghasilan negara non pajak masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '336.001 - 336.008'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '336.001 - 336.008',
            'Subdivisi Standar dari Keuangan Negara',
            NULL,
            '336.001 - 336.008 Subdivisi Standar dari Keuangan Negara',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '336' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'number_range',
            'verified',
            'pending',
            TRUE,
            FALSE,
            '[{"type":"group_header","text":"Ilmu Ekonomi"}]'::jsonb,
            '[{"file":"Kelas 330-339.pdf","page":28,"raw_title":"336.001 - 336.008 Subdivisi Standar dari Keuangan Negara"}]'::jsonb,
            28,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '336.02'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '336.02',
            'Pendapatan Negara, Penghasilan Negara',
            NULL,
            '336.02 Pendapatan Negara, Penghasilan Negara',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '336' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Ekonomi"},{"type":"note","text":"Devisa masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 330-339.pdf","page":30,"raw_title":"336.02 Pendapatan Negara, Penghasilan Negara"}]'::jsonb,
            30,
            'Devisa masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '336.2'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '336.2',
            'Pajak dan Perpajakan',
            NULL,
            '336.2 Pajak dan Perpajakan',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '336' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Ekonomi"},{"type":"note","text":"Karya komprehensif tentang pajak dan perpajakan masuk ke kelas ini."},{"type":"note","text":"Begitu juga retribusi, pungutan, tax amnesty."},{"type":"exclusion_note","text":"Jangan digunakan untuk penggelapan pajak; kelaskan di 364.1338."}]'::jsonb,
            '[{"file":"Kelas 330-339.pdf","page":31,"raw_title":"336.2 Pajak dan Perpajakan"}]'::jsonb,
            31,
            'Karya komprehensif tentang pajak dan perpajakan masuk ke kelas ini.
Begitu juga retribusi, pungutan, tax amnesty.
Jangan digunakan untuk penggelapan pajak; kelaskan di 364.1338.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '336.003'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '336.003',
            'Kamus Keuangan Negara, Ensiklopedia Keuangan Negara, Konkordans Keuangan Negara',
            NULL,
            '336.003 Kamus Keuangan Negara, Ensiklopedia Keuangan Negara, Konkordans Keuangan Negara',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '336' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Ekonomi"}]'::jsonb,
            '[{"file":"Kelas 330-339.pdf","page":29,"raw_title":"336.003 Kamus Keuangan Negara, Ensiklopedia Keuangan Negara, Konkordans Keuangan Negara"}]'::jsonb,
            29,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '336.3'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '336.3',
            'Pengeluaran dan Hutang Negara, Kebijakan Fiskal',
            NULL,
            '336.3 Pengeluaran dan Hutang Negara, Kebijakan Fiskal',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '336' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Ekonomi"},{"type":"note","text":"Karya komprehensif tentang moneter dan kebijakan fiskal masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 330-339.pdf","page":32,"raw_title":"336.3 Pengeluaran dan Hutang Negara, Kebijakan Fiskal"}]'::jsonb,
            32,
            'Karya komprehensif tentang moneter dan kebijakan fiskal masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '336.4 - 336.9'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '336.4 - 336.9',
            'Keuangan Nasional di Negara Tertentu',
            NULL,
            '336.4 - 336.9 Keuangan Nasional di Negara Tertentu',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '336' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'number_range',
            'verified',
            'pending',
            TRUE,
            FALSE,
            '[{"type":"group_header","text":"Ilmu Ekonomi"},{"type":"note","text":"Tambahkan pada nomor dasar 336 notasi 4 - 9 dari Tabel 2 ."},{"type":"example","text":"Contoh: keuangan negara Australia 336.94."}]'::jsonb,
            '[{"file":"Kelas 330-339.pdf","page":33,"raw_title":"336.4 - 336.9 Keuangan Nasional di Negara Tertentu"}]'::jsonb,
            33,
            'Tambahkan pada nomor dasar 336 notasi 4 - 9 dari Tabel 2 .
Contoh: keuangan negara Australia 336.94.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '336.005'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '336.005',
            'Terbitan Berseri Keuangan Negara, Terbitan Berkala Keuangan Negara',
            NULL,
            '336.005 Terbitan Berseri Keuangan Negara, Terbitan Berkala Keuangan Negara',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '336' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Ekonomi"},{"type":"note","text":"Majalah keuangan negara, jurnal keuangan negara, buletin keuangan negara masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 330-339.pdf","page":29,"raw_title":"336.005 Terbitan Berseri Keuangan Negara, Terbitan Berkala Keuangan Negara"}]'::jsonb,
            29,
            'Majalah keuangan negara, jurnal keuangan negara, buletin keuangan negara masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '336.007'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '336.007',
            'Pendidikan Keuangan Negara, Pelatihan Keuangan Negara',
            NULL,
            '336.007 Pendidikan Keuangan Negara, Pelatihan Keuangan Negara',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '336' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Ekonomi"}]'::jsonb,
            '[{"file":"Kelas 330-339.pdf","page":29,"raw_title":"336.007 Pendidikan Keuangan Negara, Pelatihan Keuangan Negara"}]'::jsonb,
            29,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '336.023 - 336.029'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '336.023 - 336.029',
            'Pendapatan Negara di Lokasi Tertentu',
            NULL,
            '336.023 - 336.029 Pendapatan Negara di Lokasi Tertentu',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '336' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'number_range',
            'verified',
            'pending',
            TRUE,
            FALSE,
            '[{"type":"group_header","text":"Ilmu Ekonomi"},{"type":"note","text":"Tambahkan pada nomor dasar 336.02 notasi 3 - 9 dari Tabel 2 ."},{"type":"example","text":"Contoh: pendapatan negara di Prancis 336.0244."}]'::jsonb,
            '[{"file":"Kelas 330-339.pdf","page":30,"raw_title":"336.023 - 336.029 Pendapatan Negara di Lokasi Tertentu"}]'::jsonb,
            30,
            'Tambahkan pada nomor dasar 336.02 notasi 3 - 9 dari Tabel 2 .
Contoh: pendapatan negara di Prancis 336.0244.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '336.0025'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '336.0025',
            'Direktori Keuangan Negara',
            NULL,
            '336.0025 Direktori Keuangan Negara',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '336' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Ekonomi"}]'::jsonb,
            '[{"file":"Kelas 330-339.pdf","page":29,"raw_title":"336.0025 Direktori Keuangan Negara"}]'::jsonb,
            29,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '336.0123 - 336.0129'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '336.0123 - 336.0129',
            'Keuangan Negara di Benua Tertentu',
            NULL,
            '336.0123 - 336.0129 Keuangan Negara di Benua Tertentu',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '336' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'number_range',
            'verified',
            'pending',
            TRUE,
            FALSE,
            '[{"type":"group_header","text":"Ilmu Ekonomi"},{"type":"note","text":"Tambahkan pada nomor dasar 336.012 notasi 3 - 9 dari Tabel 2 ."},{"type":"example","text":"Contoh: keuangan negara di Asia 336.0125."}]'::jsonb,
            '[{"file":"Kelas 330-339.pdf","page":29,"raw_title":"336.0123 - 336.0129 Keuangan Negara di Benua Tertentu"}]'::jsonb,
            29,
            'Tambahkan pada nomor dasar 336.012 notasi 3 - 9 dari Tabel 2 .
Contoh: keuangan negara di Asia 336.0125.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '336.0133 - 336.0139'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '336.0133 - 336.0139',
            'Keuangan Negara di Suatu Provinsi atau Daerah Tertentu',
            NULL,
            '336.0133 - 336.0139 Keuangan Negara di Suatu Provinsi atau Daerah Tertentu',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '336' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'number_range',
            'verified',
            'pending',
            TRUE,
            FALSE,
            '[{"type":"group_header","text":"Ilmu Ekonomi"},{"type":"note","text":"Tambahkan pada nomor dasar 336.013 notasi 3 - 9 dari Tabel 2 ."},{"type":"example","text":"Contoh: keuangan negara di Kanada 336.01371."},{"type":"exclusion_note","text":"Jangan digunakan untuk keuangan negara di tingkat nasional; kelaskan di 336.4 - 336.9."},{"type":"exclusion_note","text":"Jangan digunakan untuk pendapatan negara tertentu; kelaskan di 336.023 - 336.029."}]'::jsonb,
            '[{"file":"Kelas 330-339.pdf","page":29,"raw_title":"336.0133 - 336.0139 Keuangan Negara di Suatu Provinsi atau Daerah Tertentu"}]'::jsonb,
            29,
            'Tambahkan pada nomor dasar 336.013 notasi 3 - 9 dari Tabel 2 .
Contoh: keuangan negara di Kanada 336.01371.
Jangan digunakan untuk keuangan negara di tingkat nasional; kelaskan di 336.4 - 336.9.
Jangan digunakan untuk pendapatan negara tertentu; kelaskan di 336.023 - 336.029.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '336.598'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '336.598',
            'Keuangan Negara Indonesia',
            NULL,
            '336.598 Keuangan Negara Indonesia',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '336' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Ekonomi"},{"type":"note","text":"Ekonomi Internasional"}]'::jsonb,
            '[{"file":"Kelas 330-339.pdf","page":33,"raw_title":"336.598 Keuangan Negara Indonesia"}]'::jsonb,
            33,
            'Ekonomi Internasional'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '336.0901 - 336.0905'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '336.0901 - 336.0905',
            'Periode Historis dari Keuangan Negara',
            NULL,
            '336.0901 - 336.0905 Periode Historis dari Keuangan Negara',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '336' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'number_range',
            'verified',
            'pending',
            TRUE,
            FALSE,
            '[{"type":"group_header","text":"Ilmu Ekonomi"},{"type":"note","text":"Tambahkan pada nomor dasar 336.090 dengan mengikuti angka 090 notasi 0901 -0905 dari Tabel 1 ."},{"type":"example","text":"Contoh: keuangan negara pada abad ke-20 336.0904 (bukan 336.0900904)."}]'::jsonb,
            '[{"file":"Kelas 330-339.pdf","page":30,"raw_title":"336.0901 - 336.0905 Periode Historis dari Keuangan Negara"}]'::jsonb,
            30,
            'Tambahkan pada nomor dasar 336.090 dengan mengikuti angka 090 notasi 0901 -0905 dari Tabel 1 .
Contoh: keuangan negara pada abad ke-20 336.0904 (bukan 336.0900904).'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '336.0917'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '336.0917',
            'Kawasan Sosioekonomi',
            NULL,
            '336.0917 Kawasan Sosioekonomi',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '336' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Ekonomi"}]'::jsonb,
            '[{"file":"Kelas 330-339.pdf","page":31,"raw_title":"336.0917 Kawasan Sosioekonomi"}]'::jsonb,
            31,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '336.20093 - 336.20099'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '336.20093 - 336.20099',
            'Pajak Negara di Lokasi atau Daerah Tertentu',
            NULL,
            '336.20093 - 336.20099 Pajak Negara di Lokasi atau Daerah Tertentu',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '336' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'number_range',
            'verified',
            'pending',
            TRUE,
            FALSE,
            '[{"type":"group_header","text":"Ilmu Ekonomi"},{"type":"note","text":"Tambahkan pada nomor dasar 336.2009 notasi 3 - 9 dari Tabel 2 ."},{"type":"example","text":"Contoh: pajak negara di Malaysia 336.2009595."}]'::jsonb,
            '[{"file":"Kelas 330-339.pdf","page":31,"raw_title":"336.20093 - 336.20099 Pajak Negara di Lokasi atau Daerah Tertentu"}]'::jsonb,
            31,
            'Tambahkan pada nomor dasar 336.2009 notasi 3 - 9 dari Tabel 2 .
Contoh: pajak negara di Malaysia 336.2009595.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '336.20123 - 336.20129'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '336.20123 - 336.20129',
            'Pajak Negara di Benua Tertentu',
            NULL,
            '336.20123 - 336.20129 Pajak Negara di Benua Tertentu',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '336' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'number_range',
            'verified',
            'pending',
            TRUE,
            FALSE,
            '[{"type":"group_header","text":"Ilmu Ekonomi"},{"type":"note","text":"Tambahkan pada nomor dasar 336.2012 notasi 3 - 9 dari Tabel 2 ."},{"type":"example","text":"Contoh: pajak negara di Asia 336.20125."}]'::jsonb,
            '[{"file":"Kelas 330-339.pdf","page":31,"raw_title":"336.20123 - 336.20129 Pajak Negara di Benua Tertentu"}]'::jsonb,
            31,
            'Tambahkan pada nomor dasar 336.2012 notasi 3 - 9 dari Tabel 2 .
Contoh: pajak negara di Asia 336.20125.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '336.34093 - 336.34099'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '336.34093 - 336.34099',
            'Hutang Negara di Lokasi Tertentu',
            NULL,
            '336.34093 - 336.34099 Hutang Negara di Lokasi Tertentu',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '336' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'number_range',
            'verified',
            'pending',
            TRUE,
            FALSE,
            '[{"type":"group_header","text":"Ilmu Ekonomi"},{"type":"note","text":"Tambahkan pada nomor dasar 336.3409 notasi 3 - 9 dari Tabel 2 ."},{"type":"example","text":"Contoh: hutang negara Vietnam 336.3409597."}]'::jsonb,
            '[{"file":"Kelas 330-339.pdf","page":33,"raw_title":"336.34093 - 336.34099 Hutang Negara di Lokasi Tertentu"}]'::jsonb,
            33,
            'Tambahkan pada nomor dasar 336.3409 notasi 3 - 9 dari Tabel 2 .
Contoh: hutang negara Vietnam 336.3409597.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '336.34333 - 336.34339'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '336.34333 - 336.34339',
            'Hutang Negara di Area Tertentu',
            NULL,
            '336.34333 - 336.34339 Hutang Negara di Area Tertentu',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '336' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'number_range',
            'verified',
            'pending',
            TRUE,
            FALSE,
            '[{"type":"group_header","text":"Ilmu Ekonomi"},{"type":"note","text":"Tambahkan pada nomor dasar 336.3433 notasi 3 - 9 dari Tabel 2 ."},{"type":"example","text":"Contoh: hutang negara di Eropa 336.34334, hutang negara di Asia Tenggara 336.343359."}]'::jsonb,
            '[{"file":"Kelas 330-339.pdf","page":33,"raw_title":"336.34333 - 336.34339 Hutang Negara di Area Tertentu"}]'::jsonb,
            33,
            'Tambahkan pada nomor dasar 336.3433 notasi 3 - 9 dari Tabel 2 .
Contoh: hutang negara di Eropa 336.34334, hutang negara di Asia Tenggara 336.343359.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '337.1'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '337.1',
            'Kerjasama Ekonomi Multilateral',
            NULL,
            '337.1 Kerjasama Ekonomi Multilateral',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '337' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Ekonomi"},{"type":"note","text":"Integrasi ekonomi, hubungan kerjasama antarnegara dalam bidang ekonomi masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 330-339.pdf","page":34,"raw_title":"337.1 Kerjasama Ekonomi Multilateral"}]'::jsonb,
            34,
            'Integrasi ekonomi, hubungan kerjasama antarnegara dalam bidang ekonomi masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '337.3 - 337.9'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '337.3 - 337.9',
            'Kebijakan Ekonomi Luar Negeri, Kerjasama Ekonomi Bilateral',
            NULL,
            '337.3 - 337.9 Kebijakan Ekonomi Luar Negeri, Kerjasama Ekonomi Bilateral',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '337' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'number_range',
            'verified',
            'pending',
            TRUE,
            FALSE,
            '[{"type":"group_header","text":"Ilmu Ekonomi"},{"type":"note","text":"Tambahkan pada nomor dasar 337 notasi 3 - 9 dari Tabel 2 ."},{"type":"example","text":"Contoh: kebijakan ekonomi luar negeri Prancis 337.44."},{"type":"note","text":"Tambahkan \"0\" apabila melibatkan dua negara."},{"type":"example","text":"Contoh: kerjasama ekonomi Indonesia dan Prancis 337.598044."}]'::jsonb,
            '[{"file":"Kelas 330-339.pdf","page":34,"raw_title":"337.3 - 337.9 Kebijakan Ekonomi Luar Negeri, Kerjasama Ekonomi Bilateral"}]'::jsonb,
            34,
            'Tambahkan pada nomor dasar 337 notasi 3 - 9 dari Tabel 2 .
Contoh: kebijakan ekonomi luar negeri Prancis 337.44.
Tambahkan "0" apabila melibatkan dua negara.
Contoh: kerjasama ekonomi Indonesia dan Prancis 337.598044.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '337.15 - 337.19'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '337.15 - 337.19',
            'Kerjasama Ekonomi Selain Eropa',
            NULL,
            '337.15 - 337.19 Kerjasama Ekonomi Selain Eropa',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '337' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'number_range',
            'verified',
            'pending',
            TRUE,
            FALSE,
            '[{"type":"group_header","text":"Ilmu Ekonomi"},{"type":"note","text":"Tambahkan pada nomor dasar 337.1 notasi 5 - 9 dari Tabel 2 ."},{"type":"example","text":"Contoh: kerjasama ekonomi negara-negara Amerika Latin 337.18."}]'::jsonb,
            '[{"file":"Kelas 330-339.pdf","page":34,"raw_title":"337.15 - 337.19 Kerjasama Ekonomi Selain Eropa"}]'::jsonb,
            34,
            'Tambahkan pada nomor dasar 337.1 notasi 5 - 9 dari Tabel 2 .
Contoh: kerjasama ekonomi negara-negara Amerika Latin 337.18.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '337.598'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '337.598',
            'Kebijakan Ekonomi Luar Negeri Indonesia',
            NULL,
            '337.598 Kebijakan Ekonomi Luar Negeri Indonesia',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '337' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Ekonomi"},{"type":"note","text":"Kebijakan luar negeri Indonesia di bidang ekonomi masuk ke kelas ini."},{"type":"note","text":"Ekonomi Produksi"}]'::jsonb,
            '[{"file":"Kelas 330-339.pdf","page":34,"raw_title":"337.598 Kebijakan Ekonomi Luar Negeri Indonesia"}]'::jsonb,
            34,
            'Kebijakan luar negeri Indonesia di bidang ekonomi masuk ke kelas ini.
Ekonomi Produksi'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '338.001'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '338.001',
            'Filsafat dan Teori Ekonomi Produksi, Filsafat dan Teori Ekonomi Industri',
            NULL,
            '338.001 Filsafat dan Teori Ekonomi Produksi, Filsafat dan Teori Ekonomi Industri',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '338' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Ekonomi"}]'::jsonb,
            '[{"file":"Kelas 330-339.pdf","page":35,"raw_title":"338.001 Filsafat dan Teori Ekonomi Produksi, Filsafat dan Teori Ekonomi Industri"}]'::jsonb,
            35,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '338.01'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '338.01',
            'Faktor Produksi',
            NULL,
            '338.01 Faktor Produksi',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '338' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Ekonomi"},{"type":"note","text":"Karya komprehensif tentang faktor-faktor produksi masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 330-339.pdf","page":35,"raw_title":"338.01 Faktor Produksi"}]'::jsonb,
            35,
            'Karya komprehensif tentang faktor-faktor produksi masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '338.1'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '338.1',
            'Industri Pertanian, Ekonomi Pertanian',
            NULL,
            '338.1 Industri Pertanian, Ekonomi Pertanian',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '338' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Ekonomi"}]'::jsonb,
            '[{"file":"Kelas 330-339.pdf","page":37,"raw_title":"338.1 Industri Pertanian, Ekonomi Pertanian"}]'::jsonb,
            37,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '338.001 - 338.008'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '338.001 - 338.008',
            'Subdivisi Standar dari Ekonomi Produksi',
            NULL,
            '338.001 - 338.008 Subdivisi Standar dari Ekonomi Produksi',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '338' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'number_range',
            'verified',
            'pending',
            TRUE,
            FALSE,
            '[{"type":"group_header","text":"Ilmu Ekonomi"}]'::jsonb,
            '[{"file":"Kelas 330-339.pdf","page":35,"raw_title":"338.001 - 338.008 Subdivisi Standar dari Ekonomi Produksi"}]'::jsonb,
            35,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '338.02'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '338.02',
            'Produk dan Jasa',
            NULL,
            '338.02 Produk dan Jasa',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '338' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Ekonomi"}]'::jsonb,
            '[{"file":"Kelas 330-339.pdf","page":36,"raw_title":"338.02 Produk dan Jasa"}]'::jsonb,
            36,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '338.2'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '338.2',
            'Industri Pertambangan',
            NULL,
            '338.2 Industri Pertambangan',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '338' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Ekonomi"},{"type":"exclusion_note","text":"Jangan digunakan untuk teknik pertambangan; kelaskan di 622."}]'::jsonb,
            '[{"file":"Kelas 330-339.pdf","page":37,"raw_title":"338.2 Industri Pertambangan"}]'::jsonb,
            37,
            'Jangan digunakan untuk teknik pertambangan; kelaskan di 622.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '338.003'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '338.003',
            'Kamus Ekonomi Produksi, Ensiklopedia Ekonomi Produksi, Konkordans Ekonomi Produksi',
            NULL,
            '338.003 Kamus Ekonomi Produksi, Ensiklopedia Ekonomi Produksi, Konkordans Ekonomi Produksi',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '338' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Ekonomi"},{"type":"note","text":"Kamus ekonomi industri, ensiklopedia ekonomi industri. konkordans ekonomi industri masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 330-339.pdf","page":35,"raw_title":"338.003 Kamus Ekonomi Produksi, Ensiklopedia Ekonomi Produksi, Konkordans Ekonomi Produksi"}]'::jsonb,
            35,
            'Kamus ekonomi industri, ensiklopedia ekonomi industri. konkordans ekonomi industri masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '338.3'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '338.3',
            'Ekonomi Industri Lainnya',
            NULL,
            '338.3 Ekonomi Industri Lainnya',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '338' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Ekonomi"},{"type":"note","text":"Perikanan, perburuan masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 330-339.pdf","page":37,"raw_title":"338.3 Ekonomi Industri Lainnya"}]'::jsonb,
            37,
            'Perikanan, perburuan masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '338.04'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '338.04',
            'Kewirausahaan',
            NULL,
            '338.04 Kewirausahaan',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '338' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Ekonomi"},{"type":"note","text":"Kiat-kiat membuka usaha masuk ke kelas ini."},{"type":"note","text":"Begitu juga ekonomi kerakyatan."}]'::jsonb,
            '[{"file":"Kelas 330-339.pdf","page":36,"raw_title":"338.04 Kewirausahaan"}]'::jsonb,
            36,
            'Kiat-kiat membuka usaha masuk ke kelas ini.
Begitu juga ekonomi kerakyatan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '338.4'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '338.4',
            'Ekonomi Industri Sekunder dan Industri Jasa',
            NULL,
            '338.4 Ekonomi Industri Sekunder dan Industri Jasa',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '338' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Ekonomi"}]'::jsonb,
            '[{"file":"Kelas 330-339.pdf","page":37,"raw_title":"338.4 Ekonomi Industri Sekunder dan Industri Jasa"}]'::jsonb,
            37,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '338.005'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '338.005',
            'Terbitan Berseri Ekonomi Produksi, Terbitan Berkala Ekonomi Produksi',
            NULL,
            '338.005 Terbitan Berseri Ekonomi Produksi, Terbitan Berkala Ekonomi Produksi',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '338' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Ekonomi"},{"type":"note","text":"Majalah ekonomi produksi, jurnal ekonomi produksi, buletin ekonomi produksi, majalah ekonomi industri, jurnal ekonomi industri, buletin"},{"type":"note","text":"ekonomi industri masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 330-339.pdf","page":35,"raw_title":"338.005 Terbitan Berseri Ekonomi Produksi, Terbitan Berkala Ekonomi Produksi"}]'::jsonb,
            35,
            'Majalah ekonomi produksi, jurnal ekonomi produksi, buletin ekonomi produksi, majalah ekonomi industri, jurnal ekonomi industri, buletin
ekonomi industri masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '338.5'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '338.5',
            'Ekonomi Produksi Umum, Mikroekonomi',
            NULL,
            '338.5 Ekonomi Produksi Umum, Mikroekonomi',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '338' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Ekonomi"},{"type":"note","text":"Ekonomi mikro, firma masuk ke kelas ini."},{"type":"note","text":"Begitu juga risiko ekonomi."}]'::jsonb,
            '[{"file":"Kelas 330-339.pdf","page":37,"raw_title":"338.5 Ekonomi Produksi Umum, Mikroekonomi"}]'::jsonb,
            37,
            'Ekonomi mikro, firma masuk ke kelas ini.
Begitu juga risiko ekonomi.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '338.06'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '338.06',
            'Efisiensi Produksi, Efisiensi Ekonomi',
            NULL,
            '338.06 Efisiensi Produksi, Efisiensi Ekonomi',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '338' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Ekonomi"}]'::jsonb,
            '[{"file":"Kelas 330-339.pdf","page":36,"raw_title":"338.06 Efisiensi Produksi, Efisiensi Ekonomi"}]'::jsonb,
            36,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '338.6'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '338.6',
            'Organisasi Produksi',
            NULL,
            '338.6 Organisasi Produksi',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '338' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Ekonomi"},{"type":"note","text":"Karya komprehensif tentang perusahaan masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 330-339.pdf","page":38,"raw_title":"338.6 Organisasi Produksi"}]'::jsonb,
            38,
            'Karya komprehensif tentang perusahaan masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '338.007'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '338.007',
            'Pendidikan Ekonomi Produksi, Pelatihan Ekonomi Produksi',
            NULL,
            '338.007 Pendidikan Ekonomi Produksi, Pelatihan Ekonomi Produksi',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '338' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Ekonomi"},{"type":"note","text":"Pendidikan ekonomi industri, pelatihkan ekonomi industri masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 330-339.pdf","page":35,"raw_title":"338.007 Pendidikan Ekonomi Produksi, Pelatihan Ekonomi Produksi"}]'::jsonb,
            35,
            'Pendidikan ekonomi industri, pelatihkan ekonomi industri masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '338.7'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '338.7',
            'Perusahaan Bisnis, Perusahaan Bersama',
            NULL,
            '338.7 Perusahaan Bisnis, Perusahaan Bersama',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '338' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Ekonomi"},{"type":"note","text":"Perusahaan niaga, perusahaan perniagaan masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 330-339.pdf","page":39,"raw_title":"338.7 Perusahaan Bisnis, Perusahaan Bersama"}]'::jsonb,
            39,
            'Perusahaan niaga, perusahaan perniagaan masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '338.8'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '338.8',
            'Kombinasi Ekonomi, Gabungan Ekonomi',
            NULL,
            '338.8 Kombinasi Ekonomi, Gabungan Ekonomi',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '338' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Ekonomi"},{"type":"note","text":"Konsentrasi ekonomi masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 330-339.pdf","page":39,"raw_title":"338.8 Kombinasi Ekonomi, Gabungan Ekonomi"}]'::jsonb,
            39,
            'Konsentrasi ekonomi masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '338.9'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '338.9',
            'Perkembangan Ekonomi, Pertumbuhan Ekonomi',
            NULL,
            '338.9 Perkembangan Ekonomi, Pertumbuhan Ekonomi',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '338' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Ekonomi"},{"type":"note","text":"Autarki masuk ke kelas ini."},{"type":"note","text":"Begitu juga ekonomi pembangunan."}]'::jsonb,
            '[{"file":"Kelas 330-339.pdf","page":39,"raw_title":"338.9 Perkembangan Ekonomi, Pertumbuhan Ekonomi"}]'::jsonb,
            39,
            'Autarki masuk ke kelas ini.
Begitu juga ekonomi pembangunan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '338.0025'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '338.0025',
            'Direktori Ekonomi Produksi, Direktori Ekonomi Industri',
            NULL,
            '338.0025 Direktori Ekonomi Produksi, Direktori Ekonomi Industri',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '338' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Ekonomi"}]'::jsonb,
            '[{"file":"Kelas 330-339.pdf","page":35,"raw_title":"338.0025 Direktori Ekonomi Produksi, Direktori Ekonomi Industri"}]'::jsonb,
            35,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '338.091 - 338.099'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '338.091 - 338.099',
            'Survei Industri di Lokasi Tertentu',
            NULL,
            '338.091 - 338.099 Survei Industri di Lokasi Tertentu',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '338' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'number_range',
            'verified',
            'pending',
            TRUE,
            FALSE,
            '[{"type":"group_header","text":"Ilmu Ekonomi"},{"type":"note","text":"Tambahkan pada nomor dasar 338.09 notasi 1 - 9 dari Tabel 2 ."},{"type":"example","text":"Contoh: survei industri di Kanada 338.0971."}]'::jsonb,
            '[{"file":"Kelas 330-339.pdf","page":36,"raw_title":"338.091 - 338.099 Survei Industri di Lokasi Tertentu"}]'::jsonb,
            36,
            'Tambahkan pada nomor dasar 338.09 notasi 1 - 9 dari Tabel 2 .
Contoh: survei industri di Kanada 338.0971.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '338.092'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '338.092',
            'Manajer, Pebisnis, Pelaku Bisnis',
            NULL,
            '338.092 Manajer, Pebisnis, Pelaku Bisnis',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '338' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Ekonomi"},{"type":"note","text":"Ekonomi Industri Khusus"}]'::jsonb,
            '[{"file":"Kelas 330-339.pdf","page":36,"raw_title":"338.092 Manajer, Pebisnis, Pelaku Bisnis"}]'::jsonb,
            36,
            'Ekonomi Industri Khusus'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '338.93 - 338.99'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '338.93 - 338.99',
            'Perkembangan Ekonomi di Lokasi Tertentu',
            NULL,
            '338.93 - 338.99 Perkembangan Ekonomi di Lokasi Tertentu',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '338' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'number_range',
            'verified',
            'pending',
            TRUE,
            FALSE,
            '[{"type":"group_header","text":"Ilmu Ekonomi"},{"type":"note","text":"Tambahkan pada nomor dasar 338.9 notasi 3 - 9 dari Tabel 2 ."},{"type":"example","text":"Contoh: pertumbuhan ekonomi di Britania Raya 338.941."}]'::jsonb,
            '[{"file":"Kelas 330-339.pdf","page":40,"raw_title":"338.93 - 338.99 Perkembangan Ekonomi di Lokasi Tertentu"}]'::jsonb,
            40,
            'Tambahkan pada nomor dasar 338.9 notasi 3 - 9 dari Tabel 2 .
Contoh: pertumbuhan ekonomi di Britania Raya 338.941.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '338.0901 - 338.0905'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '338.0901 - 338.0905',
            'Periode Sejarah tentang Survei Industri',
            NULL,
            '338.0901 - 338.0905 Periode Sejarah tentang Survei Industri',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '338' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'number_range',
            'verified',
            'pending',
            TRUE,
            FALSE,
            '[{"type":"group_header","text":"Ilmu Ekonomi"},{"type":"note","text":"Tambahkan pada nomor dasar 338.090 dengan mengikuti angka 090 notasi 0901 - 0905 dari Tabel 1 ."},{"type":"example","text":"Contoh: survei industri pada abad ke-20 338.0904 (bukan 338.0900904)."}]'::jsonb,
            '[{"file":"Kelas 330-339.pdf","page":36,"raw_title":"338.0901 - 338.0905 Periode Sejarah tentang Survei Industri"}]'::jsonb,
            36,
            'Tambahkan pada nomor dasar 338.090 dengan mengikuti angka 090 notasi 0901 - 0905 dari Tabel 1 .
Contoh: survei industri pada abad ke-20 338.0904 (bukan 338.0900904).'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '338.09598'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '338.09598',
            'Survei Industri di Indonesia',
            NULL,
            '338.09598 Survei Industri di Indonesia',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '338' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Ekonomi"},{"type":"note","text":"Tambahkan pada nomor dasar 338.09 notasi dari Tabel 2 Perluasan Wilayah Indonesia untuk lokasi yang lebih rinci."},{"type":"example","text":"Contoh: survei industri di Kabupaten Bengkulu Utara 338.095981711."}]'::jsonb,
            '[{"file":"Kelas 330-339.pdf","page":36,"raw_title":"338.09598 Survei Industri di Indonesia"}]'::jsonb,
            36,
            'Tambahkan pada nomor dasar 338.09 notasi dari Tabel 2 Perluasan Wilayah Indonesia untuk lokasi yang lebih rinci.
Contoh: survei industri di Kabupaten Bengkulu Utara 338.095981711.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '339.2'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '339.2',
            'Distribusi Pendapatan dan Kekayaan',
            NULL,
            '339.2 Distribusi Pendapatan dan Kekayaan',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '339' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Ekonomi"}]'::jsonb,
            '[{"file":"Kelas 330-339.pdf","page":40,"raw_title":"339.2 Distribusi Pendapatan dan Kekayaan"}]'::jsonb,
            40,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '339.3'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '339.3',
            'Perhitungan Produksi dan Pemasukan',
            NULL,
            '339.3 Perhitungan Produksi dan Pemasukan',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '339' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Ekonomi"}]'::jsonb,
            '[{"file":"Kelas 330-339.pdf","page":40,"raw_title":"339.3 Perhitungan Produksi dan Pemasukan"}]'::jsonb,
            40,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '339.4'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '339.4',
            'Faktor yang Memengaruhi Produksi Nasional, Faktor yang Memengaruhi Kekayaan dan Pendapatan Nasional',
            NULL,
            '339.4 Faktor yang Memengaruhi Produksi Nasional, Faktor yang Memengaruhi Kekayaan dan Pendapatan Nasional',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '339' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Ekonomi"}]'::jsonb,
            '[{"file":"Kelas 330-339.pdf","page":41,"raw_title":"339.4 Faktor yang Memengaruhi Produksi Nasional, Faktor yang Memengaruhi Kekayaan dan Pendapatan Nasional"}]'::jsonb,
            41,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '339.5'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '339.5',
            'Kebijakan Makroekonomi, Kebijakan Ekonomi Makro',
            NULL,
            '339.5 Kebijakan Makroekonomi, Kebijakan Ekonomi Makro',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '339' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Ekonomi"},{"type":"note","text":"Kebijakan penggajian, stabilitas ekonomi, keseimbangan ekonomi masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 330-339.pdf","page":42,"raw_title":"339.5 Kebijakan Makroekonomi, Kebijakan Ekonomi Makro"}]'::jsonb,
            42,
            'Kebijakan penggajian, stabilitas ekonomi, keseimbangan ekonomi masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '339.33 - 339.39'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '339.33 - 339.39',
            'Perhitungan Produksi dan Pemasukan di Lokasi Tertentu',
            NULL,
            '339.33 - 339.39 Perhitungan Produksi dan Pemasukan di Lokasi Tertentu',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '339' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'number_range',
            'verified',
            'pending',
            TRUE,
            FALSE,
            '[{"type":"group_header","text":"Ilmu Ekonomi"},{"type":"note","text":"Tambahkan pada nomor dasar 339.3 notasi 3 - 9 dari Tabel 2 ."},{"type":"example","text":"Contoh: PDB Amerika Serikat 339.373, PNB Jepang 339.352."}]'::jsonb,
            '[{"file":"Kelas 330-339.pdf","page":41,"raw_title":"339.33 - 339.39 Perhitungan Produksi dan Pemasukan di Lokasi Tertentu"}]'::jsonb,
            41,
            'Tambahkan pada nomor dasar 339.3 notasi 3 - 9 dari Tabel 2 .
Contoh: PDB Amerika Serikat 339.373, PNB Jepang 339.352.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '339.493 - 339.499'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '339.493 - 339.499',
            'Konservasi Ekonomi di Lokasi Tertentu',
            NULL,
            '339.493 - 339.499 Konservasi Ekonomi di Lokasi Tertentu',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '339' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'number_range',
            'verified',
            'pending',
            TRUE,
            FALSE,
            '[{"type":"group_header","text":"Ilmu Ekonomi"},{"type":"note","text":"Tambahkan pada nomor dasar 339.49 notasi 3 - 9 dari Tabel 2 ."},{"type":"example","text":"Contoh: konservasi ekonomi di India 339.4954."}]'::jsonb,
            '[{"file":"Kelas 330-339.pdf","page":42,"raw_title":"339.493 - 339.499 Konservasi Ekonomi di Lokasi Tertentu"}]'::jsonb,
            42,
            'Tambahkan pada nomor dasar 339.49 notasi 3 - 9 dari Tabel 2 .
Contoh: konservasi ekonomi di India 339.4954.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '336.021'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '336.021',
            'Pendapatan Negara di Area Tertentu',
            NULL,
            '336.021 Pendapatan Negara di Area Tertentu',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '336.02' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Ekonomi"},{"type":"note","text":"Tambahkan pada nomor dasar 336.021 dengan mengikuti angka 1 notasi 11 - 19 dari Tabel 2 ."},{"type":"example","text":"Contoh: pendapatan negara di negara-negara berkembang 336.021724 (bukan 336.0211724)."}]'::jsonb,
            '[{"file":"Kelas 330-339.pdf","page":30,"raw_title":"336.021 Pendapatan Negara di Area Tertentu"}]'::jsonb,
            30,
            'Tambahkan pada nomor dasar 336.021 dengan mengikuti angka 1 notasi 11 - 19 dari Tabel 2 .
Contoh: pendapatan negara di negara-negara berkembang 336.021724 (bukan 336.0211724).'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '336.22'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '336.22',
            'Pajak Barang Tak Bergerak',
            NULL,
            '336.22 Pajak Barang Tak Bergerak',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '336.2' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Ekonomi"}]'::jsonb,
            '[{"file":"Kelas 330-339.pdf","page":32,"raw_title":"336.22 Pajak Barang Tak Bergerak"}]'::jsonb,
            32,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '336.24'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '336.24',
            'Pajak Pendapatan, Pajak Penghasilan',
            NULL,
            '336.24 Pajak Pendapatan, Pajak Penghasilan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '336.2' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Ekonomi"}]'::jsonb,
            '[{"file":"Kelas 330-339.pdf","page":32,"raw_title":"336.24 Pajak Pendapatan, Pajak Penghasilan"}]'::jsonb,
            32,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '336.27'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '336.27',
            'Pajak Lainnya',
            NULL,
            '336.27 Pajak Lainnya',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '336.2' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Ekonomi"},{"type":"note","text":"Pajak barang mewah, pajak warisan, pajak undian, pajak hadiah masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 330-339.pdf","page":32,"raw_title":"336.27 Pajak Lainnya"}]'::jsonb,
            32,
            'Pajak barang mewah, pajak warisan, pajak undian, pajak hadiah masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '336.29'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '336.29',
            'Prinsip-prinsip Perpajakan',
            NULL,
            '336.29 Prinsip-prinsip Perpajakan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '336.2' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Ekonomi"}]'::jsonb,
            '[{"file":"Kelas 330-339.pdf","page":32,"raw_title":"336.29 Prinsip-prinsip Perpajakan"}]'::jsonb,
            32,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '336.34'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '336.34',
            'Hutang Negara',
            NULL,
            '336.34 Hutang Negara',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '336.3' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Ekonomi"}]'::jsonb,
            '[{"file":"Kelas 330-339.pdf","page":33,"raw_title":"336.34 Hutang Negara"}]'::jsonb,
            33,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '336.36'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '336.36',
            'Manajemen Debit Negara',
            NULL,
            '336.36 Manajemen Debit Negara',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '336.3' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Ekonomi"}]'::jsonb,
            '[{"file":"Kelas 330-339.pdf","page":33,"raw_title":"336.36 Manajemen Debit Negara"}]'::jsonb,
            33,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '336.39'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '336.39',
            'Pengeluaran Negara',
            NULL,
            '336.39 Pengeluaran Negara',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '336.3' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Ekonomi"}]'::jsonb,
            '[{"file":"Kelas 330-339.pdf","page":33,"raw_title":"336.39 Pengeluaran Negara"}]'::jsonb,
            33,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '336.0072'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '336.0072',
            'Riset Penelitian Keuangan Negara',
            NULL,
            '336.0072 Riset Penelitian Keuangan Negara',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '336.007' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Ekonomi"},{"type":"note","text":"Eksperimen keuangan negara masuk ke kelas ini."},{"type":"note","text":"Keuangan Negara pada Tingkat Pemerintahan Tertentu"}]'::jsonb,
            '[{"file":"Kelas 330-339.pdf","page":29,"raw_title":"336.0072 Riset Penelitian Keuangan Negara"}]'::jsonb,
            29,
            'Eksperimen keuangan negara masuk ke kelas ini.
Keuangan Negara pada Tingkat Pemerintahan Tertentu'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '336.0121'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '336.0121',
            'Keuangan Negara di Area Tertentu',
            NULL,
            '336.0121 Keuangan Negara di Area Tertentu',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '336.01' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Ekonomi"},{"type":"note","text":"Tambahkan pada nomor dasar 336.0121 dengan mengikuti angka 1 notasi 11 - 19 dari Tabel 2 ."},{"type":"example","text":"Contoh: keuangan negara di negara berkembang 336.0121724 (bukan 336.01211724)."}]'::jsonb,
            '[{"file":"Kelas 330-339.pdf","page":29,"raw_title":"336.0121 Keuangan Negara di Area Tertentu"}]'::jsonb,
            29,
            'Tambahkan pada nomor dasar 336.0121 dengan mengikuti angka 1 notasi 11 - 19 dari Tabel 2 .
Contoh: keuangan negara di negara berkembang 336.0121724 (bukan 336.01211724).'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '336.207'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '336.207',
            'Pajak Usaha',
            NULL,
            '336.207 Pajak Usaha',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '336.2' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Ekonomi"},{"type":"note","text":"Karya interdisipliner tentang pajak usaha masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 330-339.pdf","page":32,"raw_title":"336.207 Pajak Usaha"}]'::jsonb,
            32,
            'Karya interdisipliner tentang pajak usaha masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '336.249'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '336.249',
            'Pajak Jaminan Sosial',
            NULL,
            '336.249 Pajak Jaminan Sosial',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '336.24' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Ekonomi"},{"type":"note","text":"Karya komprehensif tentang pajak jaminan sosial masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 330-339.pdf","page":32,"raw_title":"336.249 Pajak Jaminan Sosial"}]'::jsonb,
            32,
            'Karya komprehensif tentang pajak jaminan sosial masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '336.263'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '336.263',
            'Pajak Ekspor',
            NULL,
            '336.263 Pajak Ekspor',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '336.2' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Ekonomi"}]'::jsonb,
            '[{"file":"Kelas 330-339.pdf","page":32,"raw_title":"336.263 Pajak Ekspor"}]'::jsonb,
            32,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '336.264'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '336.264',
            'Pajak Impor',
            NULL,
            '336.264 Pajak Impor',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '336.2' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Ekonomi"}]'::jsonb,
            '[{"file":"Kelas 330-339.pdf","page":32,"raw_title":"336.264 Pajak Impor"}]'::jsonb,
            32,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '336.278'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '336.278',
            'Pajak Praduksi, Pajak Jasa, Pajak Industri',
            NULL,
            '336.278 Pajak Praduksi, Pajak Jasa, Pajak Industri',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '336.27' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Ekonomi"}]'::jsonb,
            '[{"file":"Kelas 330-339.pdf","page":32,"raw_title":"336.278 Pajak Praduksi, Pajak Jasa, Pajak Industri"}]'::jsonb,
            32,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '336.293'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '336.293',
            'Macam-macam Rabat',
            NULL,
            '336.293 Macam-macam Rabat',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '336.29' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Ekonomi"}]'::jsonb,
            '[{"file":"Kelas 330-339.pdf","page":32,"raw_title":"336.293 Macam-macam Rabat"}]'::jsonb,
            32,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '336.2012'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '336.2012',
            'Pajak Negara, Perpajakan Negara',
            NULL,
            '336.2012 Pajak Negara, Perpajakan Negara',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '336.2' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Ekonomi"}]'::jsonb,
            '[{"file":"Kelas 330-339.pdf","page":31,"raw_title":"336.2012 Pajak Negara, Perpajakan Negara"}]'::jsonb,
            31,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '336.02598'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '336.02598',
            'Pendapatan Negara di Indonesia',
            NULL,
            '336.02598 Pendapatan Negara di Indonesia',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '336.02' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Ekonomi"},{"type":"note","text":"Devisa negara Indonesia masuk ke kelas ini."},{"type":"note","text":"Tambahkan pada nomor dasar 336.02 notasi dari Tabel 2 Perluasan Wilayah Indonesia untuk lokasi yang lebih rinci."},{"type":"example","text":"Contoh: pendapatan asli daerah/PAD Kabupaten Minahasa 336.025984251."}]'::jsonb,
            '[{"file":"Kelas 330-339.pdf","page":30,"raw_title":"336.02598 Pendapatan Negara di Indonesia"}]'::jsonb,
            30,
            'Devisa negara Indonesia masuk ke kelas ini.
Tambahkan pada nomor dasar 336.02 notasi dari Tabel 2 Perluasan Wilayah Indonesia untuk lokasi yang lebih rinci.
Contoh: pendapatan asli daerah/PAD Kabupaten Minahasa 336.025984251.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '336.013598'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '336.013598',
            'Keuangan Negara di Provinsi atau Daerah Tertentu di Indonesia',
            NULL,
            '336.013598 Keuangan Negara di Provinsi atau Daerah Tertentu di Indonesia',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '336.01' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Ekonomi"},{"type":"note","text":"Tambahkan pada nomor dasar 336.013 notasi dari Tabel 2 Perluasan Wilayah Indonesia untuk lokasi yang lebih rinci."},{"type":"example","text":"Contoh: keuangan daerah Kota Manado 336.0135984241, keuangan daerah Provinsi Papua 336.01359881."},{"type":"exclusion_note","text":"Jangan digunakan untuk keuangan negara di tingkat nasional Indonesia; kelaskan di 336.598."},{"type":"exclusion_note","text":"Jangan digunakan untuk pendapatan di Indonesia dan provinsi serta daerah tertentu di Indonesia; kelaskan di 336.02598."}]'::jsonb,
            '[{"file":"Kelas 330-339.pdf","page":30,"raw_title":"336.013598 Keuangan Negara di Provinsi atau Daerah Tertentu di Indonesia"}]'::jsonb,
            30,
            'Tambahkan pada nomor dasar 336.013 notasi dari Tabel 2 Perluasan Wilayah Indonesia untuk lokasi yang lebih rinci.
Contoh: keuangan daerah Kota Manado 336.0135984241, keuangan daerah Provinsi Papua 336.01359881.
Jangan digunakan untuk keuangan negara di tingkat nasional Indonesia; kelaskan di 336.598.
Jangan digunakan untuk pendapatan di Indonesia dan provinsi serta daerah tertentu di Indonesia; kelaskan di 336.02598.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '336.20121'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '336.20121',
            'Pajak Negara di Area Tertentu',
            NULL,
            '336.20121 Pajak Negara di Area Tertentu',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '336.2012' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Ekonomi"},{"type":"note","text":"Tambahkan pada nomor dasar 336.20121 dengan mengikuti angka 1 notasi 11 - 19 dari Tabel 2 ."},{"type":"example","text":"Contoh: pajak negara di negara-negara berkembang 336.20121724 (bukan 336.201211724)."}]'::jsonb,
            '[{"file":"Kelas 330-339.pdf","page":31,"raw_title":"336.20121 Pajak Negara di Area Tertentu"}]'::jsonb,
            31,
            'Tambahkan pada nomor dasar 336.20121 dengan mengikuti angka 1 notasi 11 - 19 dari Tabel 2 .
Contoh: pajak negara di negara-negara berkembang 336.20121724 (bukan 336.201211724).'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '336.34331'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '336.34331',
            'Hutang Negara di Area Tertentu',
            NULL,
            '336.34331 Hutang Negara di Area Tertentu',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '336.34' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Ekonomi"},{"type":"note","text":"Tambahkan pada nomor dasar 336.34331 dengan mengikuti angka 1 notasi 11 - 19 dari Tabel 2 ."},{"type":"example","text":"Contoh: hutang negara di negara-negara berkembang 336.34331724 (bukan 336.343311724)."}]'::jsonb,
            '[{"file":"Kelas 330-339.pdf","page":33,"raw_title":"336.34331 Hutang Negara di Area Tertentu"}]'::jsonb,
            33,
            'Tambahkan pada nomor dasar 336.34331 dengan mengikuti angka 1 notasi 11 - 19 dari Tabel 2 .
Contoh: hutang negara di negara-negara berkembang 336.34331724 (bukan 336.343311724).'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '336.2009598'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '336.2009598',
            'Pajak Negara di Indonesia',
            NULL,
            '336.2009598 Pajak Negara di Indonesia',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '336.2' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Ekonomi"},{"type":"note","text":"Tambahkan pada nomor dasar 336.2009 notasi dari Tabel 2 Perluasan Wilayah Indonesia untuk lokasi yang lebih rinci untuk pajak"},{"type":"note","text":"daerah di Indonesia."},{"type":"example","text":"Contoh: pajak daerah di Kabupaten Magetan 336.20095982835."}]'::jsonb,
            '[{"file":"Kelas 330-339.pdf","page":31,"raw_title":"336.2009598 Pajak Negara di Indonesia"}]'::jsonb,
            31,
            'Tambahkan pada nomor dasar 336.2009 notasi dari Tabel 2 Perluasan Wilayah Indonesia untuk lokasi yang lebih rinci untuk pajak
daerah di Indonesia.
Contoh: pajak daerah di Kabupaten Magetan 336.20095982835.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '336.3409598'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '336.3409598',
            'Hutang Negara Indonesia',
            NULL,
            '336.3409598 Hutang Negara Indonesia',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '336.34' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Ekonomi"},{"type":"note","text":"Hutang luar negeri Indonesia masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 330-339.pdf","page":33,"raw_title":"336.3409598 Hutang Negara Indonesia"}]'::jsonb,
            33,
            'Hutang luar negeri Indonesia masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '337.15'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '337.15',
            'Asosiasi Pasar Bebas Asia',
            NULL,
            '337.15 Asosiasi Pasar Bebas Asia',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '337.1' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Ekonomi"}]'::jsonb,
            '[{"file":"Kelas 330-339.pdf","page":34,"raw_title":"337.15 Asosiasi Pasar Bebas Asia"}]'::jsonb,
            34,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '337.142'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '337.142',
            'Uni Eropa, Masyarakat Ekonomi Eropa, MEE',
            NULL,
            '337.142 Uni Eropa, Masyarakat Ekonomi Eropa, MEE',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '337.1' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Ekonomi"},{"type":"note","text":"Pasar Bersama Eropa, kerjasama Uni Eropa masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 330-339.pdf","page":34,"raw_title":"337.142 Uni Eropa, Masyarakat Ekonomi Eropa, MEE"}]'::jsonb,
            34,
            'Pasar Bersama Eropa, kerjasama Uni Eropa masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '337.143'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '337.143',
            'Asosiasi Pasar Bebas Eropa',
            NULL,
            '337.143 Asosiasi Pasar Bebas Eropa',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '337.1' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Ekonomi"}]'::jsonb,
            '[{"file":"Kelas 330-339.pdf","page":34,"raw_title":"337.143 Asosiasi Pasar Bebas Eropa"}]'::jsonb,
            34,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '337.159'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '337.159',
            'Masyarakat Ekonomi ASEAN, MEA',
            NULL,
            '337.159 Masyarakat Ekonomi ASEAN, MEA',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '337.15' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Ekonomi"}]'::jsonb,
            '[{"file":"Kelas 330-339.pdf","page":34,"raw_title":"337.159 Masyarakat Ekonomi ASEAN, MEA"}]'::jsonb,
            34,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '338.17'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '338.17',
            'Komoditas Pertanian, Produksi Pertanian',
            NULL,
            '338.17 Komoditas Pertanian, Produksi Pertanian',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '338.1' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Ekonomi"}]'::jsonb,
            '[{"file":"Kelas 330-339.pdf","page":37,"raw_title":"338.17 Komoditas Pertanian, Produksi Pertanian"}]'::jsonb,
            37,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '338.18'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '338.18',
            'Kebijakan Pemerintah di Bidang Pertanian',
            NULL,
            '338.18 Kebijakan Pemerintah di Bidang Pertanian',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '338.1' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Ekonomi"}]'::jsonb,
            '[{"file":"Kelas 330-339.pdf","page":37,"raw_title":"338.18 Kebijakan Pemerintah di Bidang Pertanian"}]'::jsonb,
            37,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '338.47'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '338.47',
            'Layanan Jasa dan Layanan Produk Khusus',
            NULL,
            '338.47 Layanan Jasa dan Layanan Produk Khusus',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '338.4' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Ekonomi"},{"type":"note","text":"Karya komprehensif tentang layanan industri, karya komprehensif tentang layanan ekonomi masuk ke kelas ini."},{"type":"note","text":"Begitu juga layanan prima."}]'::jsonb,
            '[{"file":"Kelas 330-339.pdf","page":37,"raw_title":"338.47 Layanan Jasa dan Layanan Produk Khusus"}]'::jsonb,
            37,
            'Karya komprehensif tentang layanan industri, karya komprehensif tentang layanan ekonomi masuk ke kelas ini.
Begitu juga layanan prima.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '338.51'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '338.51',
            'Biaya Produksi, Ongkos Produksi',
            NULL,
            '338.51 Biaya Produksi, Ongkos Produksi',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '338.5' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Ekonomi"}]'::jsonb,
            '[{"file":"Kelas 330-339.pdf","page":37,"raw_title":"338.51 Biaya Produksi, Ongkos Produksi"}]'::jsonb,
            37,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '338.52'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '338.52',
            'Harga',
            NULL,
            '338.52 Harga',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '338.5' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Ekonomi"},{"type":"note","text":"Karya komprehensif tentang harga produksi masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 330-339.pdf","page":37,"raw_title":"338.52 Harga"}]'::jsonb,
            37,
            'Karya komprehensif tentang harga produksi masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '338.54'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '338.54',
            'Fluktuasi Ekonomi',
            NULL,
            '338.54 Fluktuasi Ekonomi',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '338.5' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Ekonomi"}]'::jsonb,
            '[{"file":"Kelas 330-339.pdf","page":38,"raw_title":"338.54 Fluktuasi Ekonomi"}]'::jsonb,
            38,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '338.61'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '338.61',
            'Perusahaan Swasta',
            NULL,
            '338.61 Perusahaan Swasta',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '338.6' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Ekonomi"},{"type":"note","text":"Perusahaan perseorangan/persero, perseroan terbatas/PT masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 330-339.pdf","page":38,"raw_title":"338.61 Perusahaan Swasta"}]'::jsonb,
            38,
            'Perusahaan perseorangan/persero, perseroan terbatas/PT masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '338.62'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '338.62',
            'Perusahaan Negara',
            NULL,
            '338.62 Perusahaan Negara',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '338.6' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Ekonomi"}]'::jsonb,
            '[{"file":"Kelas 330-339.pdf","page":38,"raw_title":"338.62 Perusahaan Negara"}]'::jsonb,
            38,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '338.064'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '338.064',
            'Pengaruh Teknologi Terhadap Ekonomi',
            NULL,
            '338.064 Pengaruh Teknologi Terhadap Ekonomi',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '338.06' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Ekonomi"},{"type":"note","text":"Efek pengaruh perkembangan inovasi teknologi terhadap ekonomi dan industri masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 330-339.pdf","page":36,"raw_title":"338.064 Pengaruh Teknologi Terhadap Ekonomi"}]'::jsonb,
            36,
            'Efek pengaruh perkembangan inovasi teknologi terhadap ekonomi dan industri masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '338.64'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '338.64',
            'Ukuran Perusahaan',
            NULL,
            '338.64 Ukuran Perusahaan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '338.6' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Ekonomi"}]'::jsonb,
            '[{"file":"Kelas 330-339.pdf","page":38,"raw_title":"338.64 Ukuran Perusahaan"}]'::jsonb,
            38,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '338.0072'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '338.0072',
            'Riset Penelitian Ekonomi Produksi, Riset Penelitian Ekonomi Industri',
            NULL,
            '338.0072 Riset Penelitian Ekonomi Produksi, Riset Penelitian Ekonomi Industri',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '338.007' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Ekonomi"},{"type":"note","text":"Eksperimen ekonomi produksi, eksperimen ekonomi industri masuk ke kelas ini."},{"type":"note","text":"Faktor Produksi"}]'::jsonb,
            '[{"file":"Kelas 330-339.pdf","page":35,"raw_title":"338.0072 Riset Penelitian Ekonomi Produksi, Riset Penelitian Ekonomi Industri"}]'::jsonb,
            35,
            'Eksperimen ekonomi produksi, eksperimen ekonomi industri masuk ke kelas ini.
Faktor Produksi'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '338.83'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '338.83',
            'Penggabungan dalam Bidang Ekonomi',
            NULL,
            '338.83 Penggabungan dalam Bidang Ekonomi',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '338.8' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Ekonomi"}]'::jsonb,
            '[{"file":"Kelas 330-339.pdf","page":39,"raw_title":"338.83 Penggabungan dalam Bidang Ekonomi"}]'::jsonb,
            39,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '338.87'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '338.87',
            'Kartel',
            NULL,
            '338.87 Kartel',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '338.8' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Ekonomi"}]'::jsonb,
            '[{"file":"Kelas 330-339.pdf","page":39,"raw_title":"338.87 Kartel"}]'::jsonb,
            39,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '338.88'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '338.88',
            'Perusahaan Internasional',
            NULL,
            '338.88 Perusahaan Internasional',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '338.8' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Ekonomi"}]'::jsonb,
            '[{"file":"Kelas 330-339.pdf","page":39,"raw_title":"338.88 Perusahaan Internasional"}]'::jsonb,
            39,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '338.91'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '338.91',
            'Perkembangan Ekonomi Internasional',
            NULL,
            '338.91 Perkembangan Ekonomi Internasional',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '338.9' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Ekonomi"},{"type":"note","text":"Pertumbuhan ekonomi internasional masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 330-339.pdf","page":39,"raw_title":"338.91 Perkembangan Ekonomi Internasional"}]'::jsonb,
            39,
            'Pertumbuhan ekonomi internasional masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '338.92'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '338.92',
            'Kebijakan Khusus tentang Perkembangan Ekonomi',
            NULL,
            '338.92 Kebijakan Khusus tentang Perkembangan Ekonomi',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '338.9' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Ekonomi"},{"type":"note","text":"Kebijakan khusus tentang pertumbuhan ekonomi masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 330-339.pdf","page":39,"raw_title":"338.92 Kebijakan Khusus tentang Perkembangan Ekonomi"}]'::jsonb,
            39,
            'Kebijakan khusus tentang pertumbuhan ekonomi masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '338.521'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '338.521',
            'Teori Harga',
            NULL,
            '338.521 Teori Harga',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '338.52' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Ekonomi"}]'::jsonb,
            '[{"file":"Kelas 330-339.pdf","page":38,"raw_title":"338.521 Teori Harga"}]'::jsonb,
            38,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '338.528'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '338.528',
            'Tingkatan Harga',
            NULL,
            '338.528 Tingkatan Harga',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '338.52' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Ekonomi"},{"type":"note","text":"Indeks harga, statistik harga masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 330-339.pdf","page":38,"raw_title":"338.528 Tingkatan Harga"}]'::jsonb,
            38,
            'Indeks harga, statistik harga masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '338.542'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '338.542',
            'Perputaran Bisnis, Prospek Bisnis',
            NULL,
            '338.542 Perputaran Bisnis, Prospek Bisnis',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '338.54' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Ekonomi"}]'::jsonb,
            '[{"file":"Kelas 330-339.pdf","page":38,"raw_title":"338.542 Perputaran Bisnis, Prospek Bisnis"}]'::jsonb,
            38,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '338.604'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '338.604',
            'Lembaga Pembiayaan',
            NULL,
            '338.604 Lembaga Pembiayaan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '338.6' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Ekonomi"}]'::jsonb,
            '[{"file":"Kelas 330-339.pdf","page":38,"raw_title":"338.604 Lembaga Pembiayaan"}]'::jsonb,
            38,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '338.642'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '338.642',
            'Bisnis Kecil',
            NULL,
            '338.642 Bisnis Kecil',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '338.64' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Ekonomi"},{"type":"note","text":"Usaha kecil, usaha menengah, usaha mikro masuk ke kelas ini."},{"type":"note","text":"Begitu juga industri rumahan/usaha rumahan."}]'::jsonb,
            '[{"file":"Kelas 330-339.pdf","page":38,"raw_title":"338.642 Bisnis Kecil"}]'::jsonb,
            38,
            'Usaha kecil, usaha menengah, usaha mikro masuk ke kelas ini.
Begitu juga industri rumahan/usaha rumahan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '338.644'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '338.644',
            'Bisnis Besar',
            NULL,
            '338.644 Bisnis Besar',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '338.64' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Ekonomi"},{"type":"note","text":"Usaha besar masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 330-339.pdf","page":39,"raw_title":"338.644 Bisnis Besar"}]'::jsonb,
            39,
            'Usaha besar masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '338.922'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '338.922',
            'Subsidi Pemerintah, Hibah Pemerintah',
            NULL,
            '338.922 Subsidi Pemerintah, Hibah Pemerintah',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '338.92' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Ekonomi"}]'::jsonb,
            '[{"file":"Kelas 330-339.pdf","page":39,"raw_title":"338.922 Subsidi Pemerintah, Hibah Pemerintah"}]'::jsonb,
            39,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '338.924'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '338.924',
            'Nasionalisasi',
            NULL,
            '338.924 Nasionalisasi',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '338.92' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Ekonomi"},{"type":"note","text":"Nasionalisasi perusahaan masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 330-339.pdf","page":40,"raw_title":"338.924 Nasionalisasi"}]'::jsonb,
            40,
            'Nasionalisasi perusahaan masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '338.925'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '338.925',
            'Privatisasi',
            NULL,
            '338.925 Privatisasi',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '338.92' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Ekonomi"},{"type":"note","text":"Privatisasi perusahaan masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 330-339.pdf","page":40,"raw_title":"338.925 Privatisasi"}]'::jsonb,
            40,
            'Privatisasi perusahaan masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '338.04092'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '338.04092',
            'Wirausaha',
            NULL,
            '338.04092 Wirausaha',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '338.04' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Ekonomi"},{"type":"note","text":"Pengusaha, pedagang, saudagar masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 330-339.pdf","page":36,"raw_title":"338.04092 Wirausaha"}]'::jsonb,
            36,
            'Pengusaha, pedagang, saudagar masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '338.5212'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '338.5212',
            'Teori Permintaan',
            NULL,
            '338.5212 Teori Permintaan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '338.521' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Ekonomi"}]'::jsonb,
            '[{"file":"Kelas 330-339.pdf","page":38,"raw_title":"338.5212 Teori Permintaan"}]'::jsonb,
            38,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '338.5213'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '338.5213',
            'Teori Persediaan',
            NULL,
            '338.5213 Teori Persediaan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '338.521' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Ekonomi"}]'::jsonb,
            '[{"file":"Kelas 330-339.pdf","page":38,"raw_title":"338.5213 Teori Persediaan"}]'::jsonb,
            38,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '338.9598'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '338.9598',
            'Perkembangan Ekonomi di Indonesia, Pertumbuhan Ekonomi di Indonesia',
            NULL,
            '338.9598 Perkembangan Ekonomi di Indonesia, Pertumbuhan Ekonomi di Indonesia',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '338.9' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Ekonomi"},{"type":"note","text":"Tambahkan pada nomor dasar 338.9 notasi dari Tabel 2 Perluasan Wilayah Indonesia untuk lokasi yang lebih rinci."},{"type":"example","text":"Contoh: perkembangan ekonomi di Kabupaten Padangsidempuan 338.95981271, pertumbuhan ekonomi di Kota Sukabumi"},{"type":"note","text":"338.95982415."},{"type":"note","text":"Makroekonomi dan Topik yang Berkaitan"}]'::jsonb,
            '[{"file":"Kelas 330-339.pdf","page":40,"raw_title":"338.9598 Perkembangan Ekonomi di Indonesia, Pertumbuhan Ekonomi di Indonesia"}]'::jsonb,
            40,
            'Tambahkan pada nomor dasar 338.9 notasi dari Tabel 2 Perluasan Wilayah Indonesia untuk lokasi yang lebih rinci.
Contoh: perkembangan ekonomi di Kabupaten Padangsidempuan 338.95981271, pertumbuhan ekonomi di Kota Sukabumi
338.95982415.
Makroekonomi dan Topik yang Berkaitan'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '339.31'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '339.31',
            'Perhitungan Produksi',
            NULL,
            '339.31 Perhitungan Produksi',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '339.3' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Ekonomi"},{"type":"note","text":"Produk domestik bruto/PDB, produk nasional bruto/PNB masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 330-339.pdf","page":40,"raw_title":"339.31 Perhitungan Produksi"}]'::jsonb,
            40,
            'Produk domestik bruto/PDB, produk nasional bruto/PNB masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '339.32'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '339.32',
            'Pemasukan Nasional, Pendapatan Nasional',
            NULL,
            '339.32 Pemasukan Nasional, Pendapatan Nasional',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '339.3' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Ekonomi"},{"type":"note","text":"Produk nasional neto/PNN, pendapatan perorangan/PI, pendapatan perorangan siap pakai/DPI masuk ke kelas ini."},{"type":"note","text":"Begitu juga pendapatan nasional/NI."}]'::jsonb,
            '[{"file":"Kelas 330-339.pdf","page":40,"raw_title":"339.32 Pemasukan Nasional, Pendapatan Nasional"}]'::jsonb,
            40,
            'Produk nasional neto/PNN, pendapatan perorangan/PI, pendapatan perorangan siap pakai/DPI masuk ke kelas ini.
Begitu juga pendapatan nasional/NI.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '339.41'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '339.41',
            'Hubungan Pemasukan dengan Pengeluaran',
            NULL,
            '339.41 Hubungan Pemasukan dengan Pengeluaran',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '339.4' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Ekonomi"}]'::jsonb,
            '[{"file":"Kelas 330-339.pdf","page":41,"raw_title":"339.41 Hubungan Pemasukan dengan Pengeluaran"}]'::jsonb,
            41,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '339.42'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '339.42',
            'Biaya Hidup',
            NULL,
            '339.42 Biaya Hidup',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '339.4' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Ekonomi"}]'::jsonb,
            '[{"file":"Kelas 330-339.pdf","page":41,"raw_title":"339.42 Biaya Hidup"}]'::jsonb,
            41,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '339.47'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '339.47',
            'Konsumsi',
            NULL,
            '339.47 Konsumsi',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '339.4' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Ekonomi"},{"type":"note","text":"Karya interdisipliner tentang konsumsi masuk ke kelas ini."},{"type":"note","text":"Begitu juga standar hidup."}]'::jsonb,
            '[{"file":"Kelas 330-339.pdf","page":41,"raw_title":"339.47 Konsumsi"}]'::jsonb,
            41,
            'Karya interdisipliner tentang konsumsi masuk ke kelas ini.
Begitu juga standar hidup.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '339.49'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '339.49',
            'Konservasi Ekonomi, Penyelamatan Ekonomi',
            NULL,
            '339.49 Konservasi Ekonomi, Penyelamatan Ekonomi',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '339.4' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Ekonomi"},{"type":"note","text":"Konservasi perekonomian, penyelamatan perekonomian masuk ke kelas ini."},{"type":"exclusion_note","text":"Jangan digunakan untuk konservasi sumber daya alam; kelaskan di 333.72."}]'::jsonb,
            '[{"file":"Kelas 330-339.pdf","page":41,"raw_title":"339.49 Konservasi Ekonomi, Penyelamatan Ekonomi"}]'::jsonb,
            41,
            'Konservasi perekonomian, penyelamatan perekonomian masuk ke kelas ini.
Jangan digunakan untuk konservasi sumber daya alam; kelaskan di 333.72.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '339.491'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '339.491',
            'Konservasi Ekonomi di Area Tertentu',
            NULL,
            '339.491 Konservasi Ekonomi di Area Tertentu',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '339.49' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Ekonomi"},{"type":"note","text":"Tambahkan pada nomor dasar 339.491 dengan mengikuti angka 1 notasi 11 - 19 dari Tabel 2 ."},{"type":"example","text":"Contoh: konservasi ekonomi di negara berkembang 339.491724 (bukan 339.4911724)."}]'::jsonb,
            '[{"file":"Kelas 330-339.pdf","page":41,"raw_title":"339.491 Konservasi Ekonomi di Area Tertentu"}]'::jsonb,
            41,
            'Tambahkan pada nomor dasar 339.491 dengan mengikuti angka 1 notasi 11 - 19 dari Tabel 2 .
Contoh: konservasi ekonomi di negara berkembang 339.491724 (bukan 339.4911724).'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '339.523'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '339.523',
            'Surplus Anggaran dan Defisit Anggaran',
            NULL,
            '339.523 Surplus Anggaran dan Defisit Anggaran',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '339.5' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Ekonomi"}]'::jsonb,
            '[{"file":"Kelas 330-339.pdf","page":42,"raw_title":"339.523 Surplus Anggaran dan Defisit Anggaran"}]'::jsonb,
            42,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '339.3598'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '339.3598',
            'Perhitungan Produksi dan Pemasukan di Indonesia',
            NULL,
            '339.3598 Perhitungan Produksi dan Pemasukan di Indonesia',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '339.3' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Ekonomi"},{"type":"note","text":"Produk domestik bruto/PDB Indonesia, produk nasional bruto/PNB Indonesia masuk ke kelas ini."},{"type":"note","text":"Begitu juga produk nasional neto/PNN Indonesia, pendapatan perorangan/PI Indonesia."},{"type":"note","text":"Begitu juga pendapatan perorangan siap pakai/DPI Indonesia, pendapatan nasional/NI Indonesia."},{"type":"note","text":"Begitu juga makroekonomi di Indonesia, ekonomi makro di Indonesia."}]'::jsonb,
            '[{"file":"Kelas 330-339.pdf","page":41,"raw_title":"339.3598 Perhitungan Produksi dan Pemasukan di Indonesia"}]'::jsonb,
            41,
            'Produk domestik bruto/PDB Indonesia, produk nasional bruto/PNB Indonesia masuk ke kelas ini.
Begitu juga produk nasional neto/PNN Indonesia, pendapatan perorangan/PI Indonesia.
Begitu juga pendapatan perorangan siap pakai/DPI Indonesia, pendapatan nasional/NI Indonesia.
Begitu juga makroekonomi di Indonesia, ekonomi makro di Indonesia.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '339.49598'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '339.49598',
            'Konservasi Ekonomi di Indonesia, Penyelamatan Ekonomi di Indonesia',
            NULL,
            '339.49598 Konservasi Ekonomi di Indonesia, Penyelamatan Ekonomi di Indonesia',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '339.49' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Ekonomi"},{"type":"note","text":"Tambahkan pada nomor dasar 339.49 notasi dari Tabel 2 Perluasan Wilayah Indonesia untuk lokasi yang lebih rinci."},{"type":"example","text":"Contoh: konservasi ekonomi di Kabupaten Blora 339.495982671."}]'::jsonb,
            '[{"file":"Kelas 330-339.pdf","page":42,"raw_title":"339.49598 Konservasi Ekonomi di Indonesia, Penyelamatan Ekonomi di Indonesia"}]'::jsonb,
            42,
            'Tambahkan pada nomor dasar 339.49 notasi dari Tabel 2 Perluasan Wilayah Indonesia untuk lokasi yang lebih rinci.
Contoh: konservasi ekonomi di Kabupaten Blora 339.495982671.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    RAISE NOTICE 'DDC 336–339 (Keuangan Publik, Produksi & Makroekonomi) Selesai: % baru dimasukkan, % dilewati.', v_inserted_count, v_skipped_count;
END $$;
