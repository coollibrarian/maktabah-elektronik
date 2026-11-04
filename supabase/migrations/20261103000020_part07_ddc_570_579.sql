-- ====================================================================
-- Maktabah Elektronik — DDC 570–579 (Biologi & Ilmu Hayat) (Bagian 07 dari 09)
-- Total Entri: 186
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
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '570'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '570',
            'Biologi, Ilmu Hayat',
            NULL,
            '570 Biologi, Ilmu Hayat',
            2,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '500' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Biologi"},{"type":"note","text":"Biologi: ilmu tentang makhluk hidup."},{"type":"note","text":"Karya komprehensif tentang ilmu alam dan ilmu terapan masuk ke kelas ini."},{"type":"note","text":"Begitu juga ilmu murni, sains."}]'::jsonb,
            '[{"file":"Kelas 570-579.pdf","page":1,"raw_title":"570 Biologi, Ilmu Hayat"}]'::jsonb,
            1,
            'Biologi: ilmu tentang makhluk hidup.
Karya komprehensif tentang ilmu alam dan ilmu terapan masuk ke kelas ini.
Begitu juga ilmu murni, sains.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '570.1'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '570.1',
            'Filsafat dan Teori Biologi',
            NULL,
            '570.1 Filsafat dan Teori Biologi',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '570' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Biologi"}]'::jsonb,
            '[{"file":"Kelas 570-579.pdf","page":1,"raw_title":"570.1 Filsafat dan Teori Biologi"}]'::jsonb,
            1,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '570.1 - 570.9'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '570.1 - 570.9',
            'Subdivisi Standar dari Biologi',
            NULL,
            '570.1 - 570.9 Subdivisi Standar dari Biologi',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '570' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'number_range',
            'verified',
            'pending',
            TRUE,
            FALSE,
            '[{"type":"group_header","text":"Biologi"}]'::jsonb,
            '[{"file":"Kelas 570-579.pdf","page":1,"raw_title":"570.1 - 570.9 Subdivisi Standar dari Biologi"}]'::jsonb,
            1,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '570.2'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '570.2',
            'Teknik dan Prosedur Biologi, Alat, Perlengkapan Biologi, Mikroskopi',
            NULL,
            '570.2 Teknik dan Prosedur Biologi, Alat, Perlengkapan Biologi, Mikroskopi',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '570' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Biologi"},{"type":"exclusion_note","text":"Jangan digunakan untuk mikroskop; kelaskan di 502.82."}]'::jsonb,
            '[{"file":"Kelas 570-579.pdf","page":1,"raw_title":"570.2 Teknik dan Prosedur Biologi, Alat, Perlengkapan Biologi, Mikroskopi"}]'::jsonb,
            1,
            'Jangan digunakan untuk mikroskop; kelaskan di 502.82.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '570.3'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '570.3',
            'Kamus Biologi, Ensiklopedia Biologi, Konkordans Biologi',
            NULL,
            '570.3 Kamus Biologi, Ensiklopedia Biologi, Konkordans Biologi',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '570' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Biologi"}]'::jsonb,
            '[{"file":"Kelas 570-579.pdf","page":1,"raw_title":"570.3 Kamus Biologi, Ensiklopedia Biologi, Konkordans Biologi"}]'::jsonb,
            1,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '570.5'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '570.5',
            'Terbitan Berseri Biologi, Terbitan Berkala Umum Biologi',
            NULL,
            '570.5 Terbitan Berseri Biologi, Terbitan Berkala Umum Biologi',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '570' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Biologi"},{"type":"note","text":"Majalah biologi, jurnal biologi, buletin biologi masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 570-579.pdf","page":2,"raw_title":"570.5 Terbitan Berseri Biologi, Terbitan Berkala Umum Biologi"}]'::jsonb,
            2,
            'Majalah biologi, jurnal biologi, buletin biologi masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '570.6'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '570.6',
            'Organisasi dan Manajemen Biologi',
            NULL,
            '570.6 Organisasi dan Manajemen Biologi',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '570' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Biologi"}]'::jsonb,
            '[{"file":"Kelas 570-579.pdf","page":2,"raw_title":"570.6 Organisasi dan Manajemen Biologi"}]'::jsonb,
            2,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '570.7'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '570.7',
            'Pendidikan Biologi, Pelatihan Biologi',
            NULL,
            '570.7 Pendidikan Biologi, Pelatihan Biologi',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '570' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Biologi"}]'::jsonb,
            '[{"file":"Kelas 570-579.pdf","page":2,"raw_title":"570.7 Pendidikan Biologi, Pelatihan Biologi"}]'::jsonb,
            2,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '570.9'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '570.9',
            'Sejarah Biologi, Lokasi Geografis Tertentu Biologi',
            NULL,
            '570.9 Sejarah Biologi, Lokasi Geografis Tertentu Biologi',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '570' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Biologi"},{"type":"note","text":"Tambahkan notasi dari Tabel 2 atau Tabel 2 Perluasan Wilayah Indonesia apabila diperlukan."},{"type":"example","text":"Contoh: biologi di Indonesia 570.9598, sejarah biologi di Indonesia 570.9598."}]'::jsonb,
            '[{"file":"Kelas 570-579.pdf","page":2,"raw_title":"570.9 Sejarah Biologi, Lokasi Geografis Tertentu Biologi"}]'::jsonb,
            2,
            'Tambahkan notasi dari Tabel 2 atau Tabel 2 Perluasan Wilayah Indonesia apabila diperlukan.
Contoh: biologi di Indonesia 570.9598, sejarah biologi di Indonesia 570.9598.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '571'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '571',
            'Fisiologi',
            NULL,
            '571 Fisiologi',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '570' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Biologi"},{"type":"note","text":"Fisiologi: ilmu tentang fungsi dan proses organisme, makhluk hidup."},{"type":"note","text":"Biologi luar angkasa masuk ke kelas ini."},{"type":"exclusion_note","text":"Jangan digunakan untuk fisiologi manusia; kelaskan di 612."}]'::jsonb,
            '[{"file":"Kelas 570-579.pdf","page":2,"raw_title":"571 Fisiologi"}]'::jsonb,
            2,
            'Fisiologi: ilmu tentang fungsi dan proses organisme, makhluk hidup.
Biologi luar angkasa masuk ke kelas ini.
Jangan digunakan untuk fisiologi manusia; kelaskan di 612.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '572'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '572',
            'Biokimia',
            NULL,
            '572 Biokimia',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '570' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Biologi"},{"type":"note","text":"Krirokimia, histokimia, biokemikal masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 570-579.pdf","page":8,"raw_title":"572 Biokimia"}]'::jsonb,
            8,
            'Krirokimia, histokimia, biokemikal masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '573'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '573',
            'Sistem Fisiologi Spesifik pada Hewan',
            NULL,
            '573 Sistem Fisiologi Spesifik pada Hewan',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '570' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Biologi"},{"type":"note","text":"Sistem fisiologi spesifik pada binatang."}]'::jsonb,
            '[{"file":"Kelas 570-579.pdf","page":11,"raw_title":"573 Sistem Fisiologi Spesifik pada Hewan"}]'::jsonb,
            11,
            'Sistem fisiologi spesifik pada binatang.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '574'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '574',
            'Tidak digunakan',
            NULL,
            '574 Tidak digunakan',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '570' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'deprecated',
            'pending',
            TRUE,
            FALSE,
            '[{"type":"group_header","text":"Biologi"},{"type":"note","text":"Sistem Fisiologi Spesifik pada Tumbuhan"}]'::jsonb,
            '[{"file":"Kelas 570-579.pdf","page":12,"raw_title":"574 Tidak digunakan"}]'::jsonb,
            12,
            'Sistem Fisiologi Spesifik pada Tumbuhan'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '575'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '575',
            'Sistem Fisiologi Spesifik pada Tumbuhan',
            NULL,
            '575 Sistem Fisiologi Spesifik pada Tumbuhan',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '570' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Biologi"},{"type":"note","text":"Sistem fisiologi spesifik pada tanaman."}]'::jsonb,
            '[{"file":"Kelas 570-579.pdf","page":13,"raw_title":"575 Sistem Fisiologi Spesifik pada Tumbuhan"}]'::jsonb,
            13,
            'Sistem fisiologi spesifik pada tanaman.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '576'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '576',
            'Genetika dan Evolusi',
            NULL,
            '576 Genetika dan Evolusi',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '570' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Biologi"},{"type":"exclusion_note","text":"Jangan digunakan untuk genetika saja; kelaskan di 576.5."},{"type":"exclusion_note","text":"Jangan digunakan untuk evolusi saja; kelaskan di 576.8."}]'::jsonb,
            '[{"file":"Kelas 570-579.pdf","page":14,"raw_title":"576 Genetika dan Evolusi"}]'::jsonb,
            14,
            'Jangan digunakan untuk genetika saja; kelaskan di 576.5.
Jangan digunakan untuk evolusi saja; kelaskan di 576.8.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '577'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '577',
            'Ekologi',
            NULL,
            '577 Ekologi',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '570' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Biologi"},{"type":"note","text":"Ekologi: cabang ilmu biologi yang mempelajari hubungan antara makhluk hidup dengan lingkungannya."},{"type":"note","text":"Begitu juga lingkungan hidup, biopori, ekosistem, biota, bioma."}]'::jsonb,
            '[{"file":"Kelas 570-579.pdf","page":15,"raw_title":"577 Ekologi"}]'::jsonb,
            15,
            'Ekologi: cabang ilmu biologi yang mempelajari hubungan antara makhluk hidup dengan lingkungannya.
Begitu juga lingkungan hidup, biopori, ekosistem, biota, bioma.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '578'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '578',
            'Perkembangan Organisme dan Subjek yang Berkaitan',
            NULL,
            '578 Perkembangan Organisme dan Subjek yang Berkaitan',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '570' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Biologi"},{"type":"note","text":"Karya komprehensif tentang kehidupan di alam masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 570-579.pdf","page":19,"raw_title":"578 Perkembangan Organisme dan Subjek yang Berkaitan"}]'::jsonb,
            19,
            'Karya komprehensif tentang kehidupan di alam masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '579'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '579',
            'Mikroorganisme',
            NULL,
            '579 Mikroorganisme',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '570' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Biologi"},{"type":"note","text":"Karya komprehensif tentang mikroorganisme masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 570-579.pdf","page":20,"raw_title":"579 Mikroorganisme"}]'::jsonb,
            20,
            'Karya komprehensif tentang mikroorganisme masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '570.25'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '570.25',
            'Direktori Biologi',
            NULL,
            '570.25 Direktori Biologi',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '570.2' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Biologi"}]'::jsonb,
            '[{"file":"Kelas 570-579.pdf","page":1,"raw_title":"570.25 Direktori Biologi"}]'::jsonb,
            1,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '570.72'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '570.72',
            'Riset Penelitian Biologi',
            NULL,
            '570.72 Riset Penelitian Biologi',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '570.7' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Biologi"},{"type":"note","text":"Eksperimen biologi, percobaan biologi masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 570-579.pdf","page":2,"raw_title":"570.72 Riset Penelitian Biologi"}]'::jsonb,
            2,
            'Eksperimen biologi, percobaan biologi masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '570.92'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '570.92',
            'Ahli Biologi',
            NULL,
            '570.92 Ahli Biologi',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '570.9' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Biologi"},{"type":"note","text":"Nomor opsional: 925.7 biografi ahli biologi."},{"type":"note","text":"Fisiologi"}]'::jsonb,
            '[{"file":"Kelas 570-579.pdf","page":2,"raw_title":"570.92 Ahli Biologi"}]'::jsonb,
            2,
            'Nomor opsional: 925.7 biografi ahli biologi.
Fisiologi'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '570.285'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '570.285',
            'Pengolahan dan Analisa Data Biologi',
            NULL,
            '570.285 Pengolahan dan Analisa Data Biologi',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '570.2' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Biologi"},{"type":"note","text":"Proses komputerisasi biologi masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 570-579.pdf","page":1,"raw_title":"570.285 Pengolahan dan Analisa Data Biologi"}]'::jsonb,
            1,
            'Proses komputerisasi biologi masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '570.15195'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '570.15195',
            'Biometrik, Biometrika, Biostatistik, Biostatistika',
            NULL,
            '570.15195 Biometrik, Biometrika, Biostatistik, Biostatistika',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '570.1' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Biologi"}]'::jsonb,
            '[{"file":"Kelas 570-579.pdf","page":1,"raw_title":"570.15195 Biometrik, Biometrika, Biostatistik, Biostatistika"}]'::jsonb,
            1,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '571.1'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '571.1',
            'Fisiologi Binatang, Fisiologi Hewan',
            NULL,
            '571.1 Fisiologi Binatang, Fisiologi Hewan',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '571' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Biologi"},{"type":"note","text":"Fisiologi perbandingan, fisilogi perbandingan binatang, fisilogi perbandingan hewan masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 570-579.pdf","page":2,"raw_title":"571.1 Fisiologi Binatang, Fisiologi Hewan"}]'::jsonb,
            2,
            'Fisiologi perbandingan, fisilogi perbandingan binatang, fisilogi perbandingan hewan masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '571.2'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '571.2',
            'Fisiologi Tumbuhan dan Mikroorganisme, Tanaman dan Fisiologi Mikroorganisme',
            NULL,
            '571.2 Fisiologi Tumbuhan dan Mikroorganisme, Tanaman dan Fisiologi Mikroorganisme',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '571' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Biologi"},{"type":"note","text":"Fisiologi tanaman pertanian masuk ke kelas ini."},{"type":"exclusion_note","text":"Jangan digunakan untuk karya komprehensif tentang mikroorganisme; kelaskan di 579."}]'::jsonb,
            '[{"file":"Kelas 570-579.pdf","page":3,"raw_title":"571.2 Fisiologi Tumbuhan dan Mikroorganisme, Tanaman dan Fisiologi Mikroorganisme"}]'::jsonb,
            3,
            'Fisiologi tanaman pertanian masuk ke kelas ini.
Jangan digunakan untuk karya komprehensif tentang mikroorganisme; kelaskan di 579.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '571.3'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '571.3',
            'Anatomi dan Morfologi',
            NULL,
            '571.3 Anatomi dan Morfologi',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '571' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Biologi"},{"type":"note","text":"Anatomi: Ilmu urai tubuh."},{"type":"note","text":"Morfologi: Cabang dari biologi yang mempelajari bentuk dan susunan binatang dan tumbuhan."},{"type":"note","text":"Anatomi perbandingan masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 570-579.pdf","page":3,"raw_title":"571.3 Anatomi dan Morfologi"}]'::jsonb,
            3,
            'Anatomi: Ilmu urai tubuh.
Morfologi: Cabang dari biologi yang mempelajari bentuk dan susunan binatang dan tumbuhan.
Anatomi perbandingan masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '571.4'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '571.4',
            'Biofisika',
            NULL,
            '571.4 Biofisika',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '571' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Biologi"},{"type":"exclusion_note","text":"Jangan digunakan untuk biofisika manusia; kelaskan di 612.014."}]'::jsonb,
            '[{"file":"Kelas 570-579.pdf","page":3,"raw_title":"571.4 Biofisika"}]'::jsonb,
            3,
            'Jangan digunakan untuk biofisika manusia; kelaskan di 612.014.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '571.5'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '571.5',
            'Biologi Jaringan dan Fisiologi Region',
            NULL,
            '571.5 Biologi Jaringan dan Fisiologi Region',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '571' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Biologi"},{"type":"note","text":"Histologi, histofisiologi masuk ke kelas ini."},{"type":"note","text":"Histologi: cabang ilmu biologi yang mempelajari jaringan tubuh."}]'::jsonb,
            '[{"file":"Kelas 570-579.pdf","page":3,"raw_title":"571.5 Biologi Jaringan dan Fisiologi Region"}]'::jsonb,
            3,
            'Histologi, histofisiologi masuk ke kelas ini.
Histologi: cabang ilmu biologi yang mempelajari jaringan tubuh.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '571.6'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '571.6',
            'Biologi Sel, Sitologi',
            NULL,
            '571.6 Biologi Sel, Sitologi',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '571' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Biologi"},{"type":"note","text":"Sitologi: cabang ilmu biologi yang mempelajari pembentukan dan fungsi sel."},{"type":"note","text":"Fisiologi sel, eukariotik, protoplasma masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 570-579.pdf","page":4,"raw_title":"571.6 Biologi Sel, Sitologi"}]'::jsonb,
            4,
            'Sitologi: cabang ilmu biologi yang mempelajari pembentukan dan fungsi sel.
Fisiologi sel, eukariotik, protoplasma masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '571.7'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '571.7',
            'Kontrol Biologikal dan Sekresi',
            NULL,
            '571.7 Kontrol Biologikal dan Sekresi',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '571' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Biologi"},{"type":"note","text":"Kontrol biokimia masuk ke kelas ini."},{"type":"exclusion_note","text":"Jangan digunakan untuk sekresi; kelaskan di 571.79."},{"type":"exclusion_note","text":"Jangan digunakan untuk biokimia ditinjau dari segi biologi; kelaskan di 572."},{"type":"exclusion_note","text":"Jangan digunakan untuk biokimia ditinjau dari segi ilmu kedokteran; kelaskan di 612.015."}]'::jsonb,
            '[{"file":"Kelas 570-579.pdf","page":4,"raw_title":"571.7 Kontrol Biologikal dan Sekresi"}]'::jsonb,
            4,
            'Kontrol biokimia masuk ke kelas ini.
Jangan digunakan untuk sekresi; kelaskan di 571.79.
Jangan digunakan untuk biokimia ditinjau dari segi biologi; kelaskan di 572.
Jangan digunakan untuk biokimia ditinjau dari segi ilmu kedokteran; kelaskan di 612.015.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '571.8'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '571.8',
            'Reproduksi Hewan dan Reproduksi Tumbuhan, Pertumbuhan Hewan dan Pertumbuhan Tumbuhan',
            NULL,
            '571.8 Reproduksi Hewan dan Reproduksi Tumbuhan, Pertumbuhan Hewan dan Pertumbuhan Tumbuhan',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '571' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Biologi"},{"type":"note","text":"Karya komprehensif tentang biologi perkembangan masuk ke kelas ini."},{"type":"note","text":"Begitu juga alat reproduksi seksual hewan dan tumbuhan."},{"type":"note","text":"Begitu juga alat reproduksi seksual binatang dan tanaman."}]'::jsonb,
            '[{"file":"Kelas 570-579.pdf","page":5,"raw_title":"571.8 Reproduksi Hewan dan Reproduksi Tumbuhan, Pertumbuhan Hewan dan Pertumbuhan Tumbuhan"}]'::jsonb,
            5,
            'Karya komprehensif tentang biologi perkembangan masuk ke kelas ini.
Begitu juga alat reproduksi seksual hewan dan tumbuhan.
Begitu juga alat reproduksi seksual binatang dan tanaman.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '571.9'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '571.9',
            'Penyakit, Patologi Penyakit pada Hewan dan Tumbuhan',
            NULL,
            '571.9 Penyakit, Patologi Penyakit pada Hewan dan Tumbuhan',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '571' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Biologi"},{"type":"note","text":"Karya komprehensif tentang penyakit dan berbagai jenis penyakit masuk ke kelas ini."},{"type":"note","text":"Patologi, histopatologi, patogenesiti, patofisiologi masuk ke kelas ini."},{"type":"note","text":"Begitu juga patologi pada hewan dan tumbuhaan, histopatologi penyakit pada hewan dan tumbuhan, patogenesiti pada hewan dan"},{"type":"note","text":"tumbuhan, patofisiologi pada hewan dan tumbuhaan."}]'::jsonb,
            '[{"file":"Kelas 570-579.pdf","page":7,"raw_title":"571.9 Penyakit, Patologi Penyakit pada Hewan dan Tumbuhan"}]'::jsonb,
            7,
            'Karya komprehensif tentang penyakit dan berbagai jenis penyakit masuk ke kelas ini.
Patologi, histopatologi, patogenesiti, patofisiologi masuk ke kelas ini.
Begitu juga patologi pada hewan dan tumbuhaan, histopatologi penyakit pada hewan dan tumbuhan, patogenesiti pada hewan dan
tumbuhan, patofisiologi pada hewan dan tumbuhaan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '572.4'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '572.4',
            'Metabolisme',
            NULL,
            '572.4 Metabolisme',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '572' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Biologi"},{"type":"note","text":"Metabolisme hewan, metabolisme binatang, energi metabolisme, bioluminesensi, fotobiokimia masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 570-579.pdf","page":8,"raw_title":"572.4 Metabolisme"}]'::jsonb,
            8,
            'Metabolisme hewan, metabolisme binatang, energi metabolisme, bioluminesensi, fotobiokimia masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '572.5'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '572.5',
            'Lain-lain yang Berhubungan dengan Biokimia',
            NULL,
            '572.5 Lain-lain yang Berhubungan dengan Biokimia',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '572' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Biologi"}]'::jsonb,
            '[{"file":"Kelas 570-579.pdf","page":9,"raw_title":"572.5 Lain-lain yang Berhubungan dengan Biokimia"}]'::jsonb,
            9,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '572.6'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '572.6',
            'Protein',
            NULL,
            '572.6 Protein',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '572' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Biologi"},{"type":"note","text":"Karya komprehensif tentang protein masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 570-579.pdf","page":10,"raw_title":"572.6 Protein"}]'::jsonb,
            10,
            'Karya komprehensif tentang protein masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '572.7'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '572.7',
            'Enzim',
            NULL,
            '572.7 Enzim',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '572' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Biologi"},{"type":"note","text":"Karya komprehensif tentang enzim masuk ke kelas ini."},{"type":"note","text":"Begitu juga koenzim, kofaktor."}]'::jsonb,
            '[{"file":"Kelas 570-579.pdf","page":10,"raw_title":"572.7 Enzim"}]'::jsonb,
            10,
            'Karya komprehensif tentang enzim masuk ke kelas ini.
Begitu juga koenzim, kofaktor.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '572.8'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '572.8',
            'Biokimia Genetik',
            NULL,
            '572.8 Biokimia Genetik',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '572' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Biologi"},{"type":"note","text":"Sitogenetik/sitogenetika, biologi molekular, asam nukleat, genetika molekular, genetika fisiologis masuk ke kelas ini."},{"type":"exclusion_note","text":"Jangan digunakan untuk karya interdisipliner tentang genetik; kelaskan di 576.5."},{"type":"exclusion_note","text":"Jangan digunakan untuk teknologi genetik; kelaskan di 660.65."}]'::jsonb,
            '[{"file":"Kelas 570-579.pdf","page":11,"raw_title":"572.8 Biokimia Genetik"}]'::jsonb,
            11,
            'Sitogenetik/sitogenetika, biologi molekular, asam nukleat, genetika molekular, genetika fisiologis masuk ke kelas ini.
Jangan digunakan untuk karya interdisipliner tentang genetik; kelaskan di 576.5.
Jangan digunakan untuk teknologi genetik; kelaskan di 660.65.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '573.1'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '573.1',
            'Sistem Sirkulasi Hewan, Sistem Sirkulasi Binatang',
            NULL,
            '573.1 Sistem Sirkulasi Hewan, Sistem Sirkulasi Binatang',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '573' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Biologi"},{"type":"note","text":"Sirkulasi darah hewan, pembuluh darah hewan."}]'::jsonb,
            '[{"file":"Kelas 570-579.pdf","page":12,"raw_title":"573.1 Sistem Sirkulasi Hewan, Sistem Sirkulasi Binatang"}]'::jsonb,
            12,
            'Sirkulasi darah hewan, pembuluh darah hewan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '573.2'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '573.2',
            'Sistem Pernafasan Hewan, Sistem Pernafasan Binatang',
            NULL,
            '573.2 Sistem Pernafasan Hewan, Sistem Pernafasan Binatang',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '573' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Biologi"},{"type":"note","text":"Paru-paru hewan masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 570-579.pdf","page":12,"raw_title":"573.2 Sistem Pernafasan Hewan, Sistem Pernafasan Binatang"}]'::jsonb,
            12,
            'Paru-paru hewan masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '573.3'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '573.3',
            'Sistem Pencernaan Hewan, Sistem Pencernaan Binatang',
            NULL,
            '573.3 Sistem Pencernaan Hewan, Sistem Pencernaan Binatang',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '573' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Biologi"},{"type":"note","text":"Mulut hewan, perut hewan, pankreas hewan, liver hewan masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 570-579.pdf","page":12,"raw_title":"573.3 Sistem Pencernaan Hewan, Sistem Pencernaan Binatang"}]'::jsonb,
            12,
            'Mulut hewan, perut hewan, pankreas hewan, liver hewan masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '573.4'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '573.4',
            'Sistem Endokrin dan Pembuangan pada Binatang',
            NULL,
            '573.4 Sistem Endokrin dan Pembuangan pada Binatang',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '573' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Biologi"},{"type":"note","text":"Endokrinologi hewan/binatang masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 570-579.pdf","page":12,"raw_title":"573.4 Sistem Endokrin dan Pembuangan pada Binatang"}]'::jsonb,
            12,
            'Endokrinologi hewan/binatang masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '573.5'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '573.5',
            'Kulit Hewan, Kulit Binatang',
            NULL,
            '573.5 Kulit Hewan, Kulit Binatang',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '573' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Biologi"},{"type":"note","text":"Warna kulit hewan, rambut hewan, bulu hewan, ekor hewan, kuku hewan masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 570-579.pdf","page":12,"raw_title":"573.5 Kulit Hewan, Kulit Binatang"}]'::jsonb,
            12,
            'Warna kulit hewan, rambut hewan, bulu hewan, ekor hewan, kuku hewan masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '573.6'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '573.6',
            'Sistem Reproduksi Hewan, Sistem Reproduksi Binatang',
            NULL,
            '573.6 Sistem Reproduksi Hewan, Sistem Reproduksi Binatang',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '573' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Biologi"},{"type":"note","text":"Organ genital hewan, organ seksual hewan, alat kelamin hewan masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 570-579.pdf","page":12,"raw_title":"573.6 Sistem Reproduksi Hewan, Sistem Reproduksi Binatang"}]'::jsonb,
            12,
            'Organ genital hewan, organ seksual hewan, alat kelamin hewan masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '573.7'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '573.7',
            'Sistem Otot Hewan dan Tulang Hewan, Sistem Otot Binatang dan Tulang Binatang',
            NULL,
            '573.7 Sistem Otot Hewan dan Tulang Hewan, Sistem Otot Binatang dan Tulang Binatang',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '573' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Biologi"},{"type":"note","text":"Organ gerak hewan, kerangka hewan, kerangka binatang masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 570-579.pdf","page":12,"raw_title":"573.7 Sistem Otot Hewan dan Tulang Hewan, Sistem Otot Binatang dan Tulang Binatang"}]'::jsonb,
            12,
            'Organ gerak hewan, kerangka hewan, kerangka binatang masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '573.8'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '573.8',
            'Sistem Saraf dan Sensor Hewan',
            NULL,
            '573.8 Sistem Saraf dan Sensor Hewan',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '573' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Biologi"},{"type":"note","text":"Organ-organ sensitif hewan, peraba hewan, perasa hewan, penciuman hewan, pendengaran hewan masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 570-579.pdf","page":12,"raw_title":"573.8 Sistem Saraf dan Sensor Hewan"}]'::jsonb,
            12,
            'Organ-organ sensitif hewan, peraba hewan, perasa hewan, penciuman hewan, pendengaran hewan masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '573.9'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '573.9',
            'Sistem dan Organ Lain pada Hewan',
            NULL,
            '573.9 Sistem dan Organ Lain pada Hewan',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '573' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Biologi"},{"type":"note","text":"Organ berlistrik hewan masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 570-579.pdf","page":12,"raw_title":"573.9 Sistem dan Organ Lain pada Hewan"}]'::jsonb,
            12,
            'Organ berlistrik hewan masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '575.4'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '575.4',
            'Batang Tumbuhan, Batang Tanaman',
            NULL,
            '575.4 Batang Tumbuhan, Batang Tanaman',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '575' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Biologi"},{"type":"note","text":"Batang pohon, kambium, umbi-umbian masuk ke kelas ini."},{"type":"note","text":"Begitu juga fisiologi warna tumbuhan."}]'::jsonb,
            '[{"file":"Kelas 570-579.pdf","page":13,"raw_title":"575.4 Batang Tumbuhan, Batang Tanaman"}]'::jsonb,
            13,
            'Batang pohon, kambium, umbi-umbian masuk ke kelas ini.
Begitu juga fisiologi warna tumbuhan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '575.5'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '575.5',
            'Akar dan Daun-daunan',
            NULL,
            '575.5 Akar dan Daun-daunan',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '575' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Biologi"}]'::jsonb,
            '[{"file":"Kelas 570-579.pdf","page":13,"raw_title":"575.5 Akar dan Daun-daunan"}]'::jsonb,
            13,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '575.6'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '575.6',
            'Organ Reproduksi Tumbuhan dan Organ Reproduksi Bunga',
            NULL,
            '575.6 Organ Reproduksi Tumbuhan dan Organ Reproduksi Bunga',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '575' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Biologi"}]'::jsonb,
            '[{"file":"Kelas 570-579.pdf","page":13,"raw_title":"575.6 Organ Reproduksi Tumbuhan dan Organ Reproduksi Bunga"}]'::jsonb,
            13,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '575.7'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '575.7',
            'Sistem Sirkulasi pada Tumbuhan, Sistem Penyimpanan Makanan pada Tumbuhan, Sistem Pembuangan pada Tumbuhan',
            NULL,
            '575.7 Sistem Sirkulasi pada Tumbuhan, Sistem Penyimpanan Makanan pada Tumbuhan, Sistem Pembuangan pada Tumbuhan',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '575' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Biologi"},{"type":"note","text":"Ekskresi tumbuhan masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 570-579.pdf","page":13,"raw_title":"575.7 Sistem Sirkulasi pada Tumbuhan, Sistem Penyimpanan Makanan pada Tumbuhan, Sistem Pembuangan pada Tumbuhan"}]'::jsonb,
            13,
            'Ekskresi tumbuhan masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '575.8'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '575.8',
            'Transpirasi Tumbuhan, Transpirasi Tanaman',
            NULL,
            '575.8 Transpirasi Tumbuhan, Transpirasi Tanaman',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '575' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Biologi"},{"type":"note","text":"Sistem pernafasan pada tumbuhan masuk ke kelas ini."},{"type":"note","text":"Begitu juga pertukaran gas dari jaringan permukaan tumbuhan."}]'::jsonb,
            '[{"file":"Kelas 570-579.pdf","page":13,"raw_title":"575.8 Transpirasi Tumbuhan, Transpirasi Tanaman"}]'::jsonb,
            13,
            'Sistem pernafasan pada tumbuhan masuk ke kelas ini.
Begitu juga pertukaran gas dari jaringan permukaan tumbuhan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '575.9'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '575.9',
            'Tingkah Laku Tumbuhan, Tingkah Laku Tanaman',
            NULL,
            '575.9 Tingkah Laku Tumbuhan, Tingkah Laku Tanaman',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '575' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Biologi"},{"type":"note","text":"Psikologi tumbuhan, psikologi tanaman masuk ke kelas ini."},{"type":"note","text":"Begitu juga gerakan tumbuhan, sensitifitas tumbuhan, tumbuhan predator."},{"type":"note","text":"Genetika dan Evolusi"}]'::jsonb,
            '[{"file":"Kelas 570-579.pdf","page":13,"raw_title":"575.9 Tingkah Laku Tumbuhan, Tingkah Laku Tanaman"}]'::jsonb,
            13,
            'Psikologi tumbuhan, psikologi tanaman masuk ke kelas ini.
Begitu juga gerakan tumbuhan, sensitifitas tumbuhan, tumbuhan predator.
Genetika dan Evolusi'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '576.5'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '576.5',
            'Genetik, Genetika',
            NULL,
            '576.5 Genetik, Genetika',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '576' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Biologi"},{"type":"note","text":"Karya interdisipliner tentang genetik, karya interdisipliner tentang genetika masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 570-579.pdf","page":14,"raw_title":"576.5 Genetik, Genetika"}]'::jsonb,
            14,
            'Karya interdisipliner tentang genetik, karya interdisipliner tentang genetika masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '576.8'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '576.8',
            'Evolusi',
            NULL,
            '576.8 Evolusi',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '576' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Biologi"},{"type":"note","text":"Homoplasy masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 570-579.pdf","page":14,"raw_title":"576.8 Evolusi"}]'::jsonb,
            14,
            'Homoplasy masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '577.01'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '577.01',
            'Filsafat dan Teori Ekologi',
            NULL,
            '577.01 Filsafat dan Teori Ekologi',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '577' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Biologi"}]'::jsonb,
            '[{"file":"Kelas 570-579.pdf","page":15,"raw_title":"577.01 Filsafat dan Teori Ekologi"}]'::jsonb,
            15,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '577.1'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '577.1',
            'Proses Ekosistem Spesifik',
            NULL,
            '577.1 Proses Ekosistem Spesifik',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '577' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Biologi"}]'::jsonb,
            '[{"file":"Kelas 570-579.pdf","page":16,"raw_title":"577.1 Proses Ekosistem Spesifik"}]'::jsonb,
            16,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '577.01 - 577.09'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '577.01 - 577.09',
            'Subdivisi Standar dari Ekologi',
            NULL,
            '577.01 - 577.09 Subdivisi Standar dari Ekologi',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '577' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'number_range',
            'verified',
            'pending',
            TRUE,
            FALSE,
            '[{"type":"group_header","text":"Biologi"}]'::jsonb,
            '[{"file":"Kelas 570-579.pdf","page":15,"raw_title":"577.01 - 577.09 Subdivisi Standar dari Ekologi"}]'::jsonb,
            15,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '577.2'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '577.2',
            'Faktor-faktor Khusus yang Memengaruhi Ekologi',
            NULL,
            '577.2 Faktor-faktor Khusus yang Memengaruhi Ekologi',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '577' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Biologi"},{"type":"note","text":"Faktor cuaca, faktor polusi, faktor-faktor lain yang disebabkan manusia masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 570-579.pdf","page":17,"raw_title":"577.2 Faktor-faktor Khusus yang Memengaruhi Ekologi"}]'::jsonb,
            17,
            'Faktor cuaca, faktor polusi, faktor-faktor lain yang disebabkan manusia masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '577.03'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '577.03',
            'Kamus Ekologi, Ensiklopedia Ekologi, Konkordans Ekologi',
            NULL,
            '577.03 Kamus Ekologi, Ensiklopedia Ekologi, Konkordans Ekologi',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '577' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Biologi"}]'::jsonb,
            '[{"file":"Kelas 570-579.pdf","page":15,"raw_title":"577.03 Kamus Ekologi, Ensiklopedia Ekologi, Konkordans Ekologi"}]'::jsonb,
            15,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '577.3'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '577.3',
            'Ekologi Hutan, Ekologi Kehutanan',
            NULL,
            '577.3 Ekologi Hutan, Ekologi Kehutanan',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '577' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Biologi"},{"type":"note","text":"Ekologi hutan hujan masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 570-579.pdf","page":17,"raw_title":"577.3 Ekologi Hutan, Ekologi Kehutanan"}]'::jsonb,
            17,
            'Ekologi hutan hujan masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '577.4'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '577.4',
            'Ekologi Padang Rumput',
            NULL,
            '577.4 Ekologi Padang Rumput',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '577' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Biologi"},{"type":"note","text":"Ekologi sabana masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 570-579.pdf","page":17,"raw_title":"577.4 Ekologi Padang Rumput"}]'::jsonb,
            17,
            'Ekologi sabana masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '577.05'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '577.05',
            'Terbitan Berseri Ekologi, Terbitan Berkala Umum Ekologi',
            NULL,
            '577.05 Terbitan Berseri Ekologi, Terbitan Berkala Umum Ekologi',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '577' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Biologi"},{"type":"note","text":"Majalah ekologi, jurnal ekologi, buletin ekologi masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 570-579.pdf","page":16,"raw_title":"577.05 Terbitan Berseri Ekologi, Terbitan Berkala Umum Ekologi"}]'::jsonb,
            16,
            'Majalah ekologi, jurnal ekologi, buletin ekologi masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '577.06'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '577.06',
            'Organisasi dan Manajemen Ekologi',
            NULL,
            '577.06 Organisasi dan Manajemen Ekologi',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '577' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Biologi"}]'::jsonb,
            '[{"file":"Kelas 570-579.pdf","page":16,"raw_title":"577.06 Organisasi dan Manajemen Ekologi"}]'::jsonb,
            16,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '577.6'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '577.6',
            'Ekologi Perairan dan Ekologi Air Tawar',
            NULL,
            '577.6 Ekologi Perairan dan Ekologi Air Tawar',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '577' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Biologi"},{"type":"note","text":"Limnogi biologikal masuk ke kelas ini."},{"type":"note","text":"Begitu juga ekologi danau dan kolam, ekologi sungai, ekologi hutan mangrove, ekologi hutan bakau, ekologi rawa, ekologi payau,"},{"type":"note","text":"ekologi lahan gambut."}]'::jsonb,
            '[{"file":"Kelas 570-579.pdf","page":18,"raw_title":"577.6 Ekologi Perairan dan Ekologi Air Tawar"}]'::jsonb,
            18,
            'Limnogi biologikal masuk ke kelas ini.
Begitu juga ekologi danau dan kolam, ekologi sungai, ekologi hutan mangrove, ekologi hutan bakau, ekologi rawa, ekologi payau,
ekologi lahan gambut.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '577.07'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '577.07',
            'Pendidikan Ekologi, Pelatihan Ekologi',
            NULL,
            '577.07 Pendidikan Ekologi, Pelatihan Ekologi',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '577' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Biologi"}]'::jsonb,
            '[{"file":"Kelas 570-579.pdf","page":16,"raw_title":"577.07 Pendidikan Ekologi, Pelatihan Ekologi"}]'::jsonb,
            16,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '577.7'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '577.7',
            'Ekologi Lautan',
            NULL,
            '577.7 Ekologi Lautan',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '577' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Biologi"},{"type":"note","text":"Ekologi air asin masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 570-579.pdf","page":18,"raw_title":"577.7 Ekologi Lautan"}]'::jsonb,
            18,
            'Ekologi air asin masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '577.8'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '577.8',
            'Sinikologi',
            NULL,
            '577.8 Sinikologi',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '577' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Biologi"},{"type":"note","text":"Sinekologi: cabang ilmu ekologi yang mempelajari struktur dan perkembangan ekologi tumbuhan dan hewan."}]'::jsonb,
            '[{"file":"Kelas 570-579.pdf","page":19,"raw_title":"577.8 Sinikologi"}]'::jsonb,
            19,
            'Sinekologi: cabang ilmu ekologi yang mempelajari struktur dan perkembangan ekologi tumbuhan dan hewan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '577.09'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '577.09',
            'Sejarah Ekologi, Lokasi Geografis Tertentu Ekologi',
            NULL,
            '577.09 Sejarah Ekologi, Lokasi Geografis Tertentu Ekologi',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '577' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Biologi"},{"type":"note","text":"Tambahkan notasi dari Tabel 2 atau Tabel 2 Perluasan Wilayah Indonesia apabila diperlukan."},{"type":"example","text":"Contoh: ekologi di Indonesia 577.09598, sejarah ekologi di Indonesia 577.09598."}]'::jsonb,
            '[{"file":"Kelas 570-579.pdf","page":16,"raw_title":"577.09 Sejarah Ekologi, Lokasi Geografis Tertentu Ekologi"}]'::jsonb,
            16,
            'Tambahkan notasi dari Tabel 2 atau Tabel 2 Perluasan Wilayah Indonesia apabila diperlukan.
Contoh: ekologi di Indonesia 577.09598, sejarah ekologi di Indonesia 577.09598.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '577.025'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '577.025',
            'Direktori Ekologi',
            NULL,
            '577.025 Direktori Ekologi',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '577' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Biologi"}]'::jsonb,
            '[{"file":"Kelas 570-579.pdf","page":15,"raw_title":"577.025 Direktori Ekologi"}]'::jsonb,
            15,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '577.51'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '577.51',
            'Ekologi Pantai, Ekologi Pesisir',
            NULL,
            '577.51 Ekologi Pantai, Ekologi Pesisir',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '577' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Biologi"}]'::jsonb,
            '[{"file":"Kelas 570-579.pdf","page":17,"raw_title":"577.51 Ekologi Pantai, Ekologi Pesisir"}]'::jsonb,
            17,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '577.52'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '577.52',
            'Ekologi Kepulauan, Ekologi Pulau',
            NULL,
            '577.52 Ekologi Kepulauan, Ekologi Pulau',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '577' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Biologi"}]'::jsonb,
            '[{"file":"Kelas 570-579.pdf","page":17,"raw_title":"577.52 Ekologi Kepulauan, Ekologi Pulau"}]'::jsonb,
            17,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '577.53'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '577.53',
            'Ekologi Pegunungan, Ekologi Gunung',
            NULL,
            '577.53 Ekologi Pegunungan, Ekologi Gunung',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '577' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Biologi"}]'::jsonb,
            '[{"file":"Kelas 570-579.pdf","page":17,"raw_title":"577.53 Ekologi Pegunungan, Ekologi Gunung"}]'::jsonb,
            17,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '577.54'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '577.54',
            'Ekologi Gurun Pasir, Ekologi Padang Pasir',
            NULL,
            '577.54 Ekologi Gurun Pasir, Ekologi Padang Pasir',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '577' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Biologi"}]'::jsonb,
            '[{"file":"Kelas 570-579.pdf","page":17,"raw_title":"577.54 Ekologi Gurun Pasir, Ekologi Padang Pasir"}]'::jsonb,
            17,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '577.55'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '577.55',
            'Ekologi Pertanian',
            NULL,
            '577.55 Ekologi Pertanian',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '577' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Biologi"}]'::jsonb,
            '[{"file":"Kelas 570-579.pdf","page":17,"raw_title":"577.55 Ekologi Pertanian"}]'::jsonb,
            17,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '577.56'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '577.56',
            'Ekologi Perkotaan',
            NULL,
            '577.56 Ekologi Perkotaan',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '577' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Biologi"}]'::jsonb,
            '[{"file":"Kelas 570-579.pdf","page":17,"raw_title":"577.56 Ekologi Perkotaan"}]'::jsonb,
            17,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '577.57'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '577.57',
            'Ekologi Tanah',
            NULL,
            '577.57 Ekologi Tanah',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '577' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Biologi"}]'::jsonb,
            '[{"file":"Kelas 570-579.pdf","page":17,"raw_title":"577.57 Ekologi Tanah"}]'::jsonb,
            17,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '577.73 - 577.75'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '577.73 - 577.75',
            'Ekologi Samudra dan Lautan Tertentu',
            NULL,
            '577.73 - 577.75 Ekologi Samudra dan Lautan Tertentu',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '577' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'number_range',
            'verified',
            'pending',
            TRUE,
            FALSE,
            '[{"type":"group_header","text":"Biologi"},{"type":"note","text":"Tambahkan pada nomor dasar 577.7 notasi 163 - 165 dari Tabel 2 ."},{"type":"example","text":"Contoh: ekologi di Samudra Atlantik 577.74 (bukan 577.73164)."}]'::jsonb,
            '[{"file":"Kelas 570-579.pdf","page":18,"raw_title":"577.73 - 577.75 Ekologi Samudra dan Lautan Tertentu"}]'::jsonb,
            18,
            'Tambahkan pada nomor dasar 577.7 notasi 163 - 165 dari Tabel 2 .
Contoh: ekologi di Samudra Atlantik 577.74 (bukan 577.73164).'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '577.584'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '577.584',
            'Ekologi Gua',
            NULL,
            '577.584 Ekologi Gua',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '577' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Biologi"}]'::jsonb,
            '[{"file":"Kelas 570-579.pdf","page":17,"raw_title":"577.584 Ekologi Gua"}]'::jsonb,
            17,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '577.586'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '577.586',
            'Ekologi Tundra, Ekologi Daerah Gletser dan Bersalju',
            NULL,
            '577.586 Ekologi Tundra, Ekologi Daerah Gletser dan Bersalju',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '577' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Biologi"}]'::jsonb,
            '[{"file":"Kelas 570-579.pdf","page":18,"raw_title":"577.586 Ekologi Tundra, Ekologi Daerah Gletser dan Bersalju"}]'::jsonb,
            18,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '578.4'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '578.4',
            'Adaptasi Organisme',
            NULL,
            '578.4 Adaptasi Organisme',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '578' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Biologi"}]'::jsonb,
            '[{"file":"Kelas 570-579.pdf","page":19,"raw_title":"578.4 Adaptasi Organisme"}]'::jsonb,
            19,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '578.6'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '578.6',
            'Jenis Organisme Nontaksonomik',
            NULL,
            '578.6 Jenis Organisme Nontaksonomik',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '578' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Biologi"},{"type":"note","text":"Nontaksonomik: tidak terklasifikasi."}]'::jsonb,
            '[{"file":"Kelas 570-579.pdf","page":19,"raw_title":"578.6 Jenis Organisme Nontaksonomik"}]'::jsonb,
            19,
            'Nontaksonomik: tidak terklasifikasi.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '578.7'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '578.7',
            'Karakteristik Organisme di Lingkungan Tertentu',
            NULL,
            '578.7 Karakteristik Organisme di Lingkungan Tertentu',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '578' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Biologi"},{"type":"note","text":"Biologi lingkungan khusus masuk ke kelas ini."},{"type":"note","text":"Begitu juga karakteristik organisme di daratan, karakteristik organisme di perairan."}]'::jsonb,
            '[{"file":"Kelas 570-579.pdf","page":20,"raw_title":"578.7 Karakteristik Organisme di Lingkungan Tertentu"}]'::jsonb,
            20,
            'Biologi lingkungan khusus masuk ke kelas ini.
Begitu juga karakteristik organisme di daratan, karakteristik organisme di perairan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '578.012'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '578.012',
            'Klasifikasi Organisme',
            NULL,
            '578.012 Klasifikasi Organisme',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '578' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Biologi"},{"type":"note","text":"Taksonomi: ilmu klasifikasi tumbuhan dan binatang."},{"type":"note","text":"Spesies, taksonomi masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 570-579.pdf","page":19,"raw_title":"578.012 Klasifikasi Organisme"}]'::jsonb,
            19,
            'Taksonomi: ilmu klasifikasi tumbuhan dan binatang.
Spesies, taksonomi masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '579.2'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '579.2',
            'Virus, Virologi',
            NULL,
            '579.2 Virus, Virologi',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '579' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Biologi"},{"type":"note","text":"Karya komprehensif tentang virus masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 570-579.pdf","page":20,"raw_title":"579.2 Virus, Virologi"}]'::jsonb,
            20,
            'Karya komprehensif tentang virus masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '579.3'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '579.3',
            'Bakteri, Bakteriologi',
            NULL,
            '579.3 Bakteri, Bakteriologi',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '579' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Biologi"},{"type":"note","text":"Karya komprehensif tentang bakteri masuk ke kelas ini."},{"type":"note","text":"Begitu juga mycoplasma, rhizobium, baksil, mycobacteria, hewan pengurai."}]'::jsonb,
            '[{"file":"Kelas 570-579.pdf","page":20,"raw_title":"579.3 Bakteri, Bakteriologi"}]'::jsonb,
            20,
            'Karya komprehensif tentang bakteri masuk ke kelas ini.
Begitu juga mycoplasma, rhizobium, baksil, mycobacteria, hewan pengurai.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '579.4'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '579.4',
            'Protozoa',
            NULL,
            '579.4 Protozoa',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '579' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Biologi"},{"type":"note","text":"Karya komprehensif tentang protozoa masuk ke kelas ini."},{"type":"note","text":"Begitu juga rhizopodea, amuba, sporozoa, cnidospora, hymenostomatida."}]'::jsonb,
            '[{"file":"Kelas 570-579.pdf","page":20,"raw_title":"579.4 Protozoa"}]'::jsonb,
            20,
            'Karya komprehensif tentang protozoa masuk ke kelas ini.
Begitu juga rhizopodea, amuba, sporozoa, cnidospora, hymenostomatida.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '579.5'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '579.5',
            'Jamur',
            NULL,
            '579.5 Jamur',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '579' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Biologi"},{"type":"note","text":"Karya komprehensif tentang fungi, karya komprehensif tentang jamur masuk ke kelas ini."},{"type":"note","text":"Begitu juga mikologi, myxomycotina, oomycetes, jamur penisilin, discomycetes."},{"type":"note","text":"Mikologi: cabang ilmu biologi yang mempelajari tentang jamur."}]'::jsonb,
            '[{"file":"Kelas 570-579.pdf","page":20,"raw_title":"579.5 Jamur"}]'::jsonb,
            20,
            'Karya komprehensif tentang fungi, karya komprehensif tentang jamur masuk ke kelas ini.
Begitu juga mikologi, myxomycotina, oomycetes, jamur penisilin, discomycetes.
Mikologi: cabang ilmu biologi yang mempelajari tentang jamur.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '579.6'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '579.6',
            'Cendawan',
            NULL,
            '579.6 Cendawan',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '579' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Biologi"},{"type":"note","text":"Karya komprehensif tentang cendawan masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 570-579.pdf","page":21,"raw_title":"579.6 Cendawan"}]'::jsonb,
            21,
            'Karya komprehensif tentang cendawan masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '579.7'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '579.7',
            'Lumut',
            NULL,
            '579.7 Lumut',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '579' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Biologi"}]'::jsonb,
            '[{"file":"Kelas 570-579.pdf","page":21,"raw_title":"579.7 Lumut"}]'::jsonb,
            21,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '579.8'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '579.8',
            'Ganggang',
            NULL,
            '579.8 Ganggang',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '579' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Biologi"},{"type":"note","text":"Karya komprehensif tentang algae, karya komprehensif tentang ganggang masuk ke kelas ini."},{"type":"note","text":"Begitu juga algologi, fikologi, rumput laut."},{"type":"note","text":"Algologi: ilmu yang mempelajari tentang ganggang."}]'::jsonb,
            '[{"file":"Kelas 570-579.pdf","page":21,"raw_title":"579.8 Ganggang"}]'::jsonb,
            21,
            'Karya komprehensif tentang algae, karya komprehensif tentang ganggang masuk ke kelas ini.
Begitu juga algologi, fikologi, rumput laut.
Algologi: ilmu yang mempelajari tentang ganggang.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '571.43'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '571.43',
            'Biomekanik, Biodinamik',
            NULL,
            '571.43 Biomekanik, Biodinamik',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '571.4' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Biologi"}]'::jsonb,
            '[{"file":"Kelas 570-579.pdf","page":3,"raw_title":"571.43 Biomekanik, Biodinamik"}]'::jsonb,
            3,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '571.45'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '571.45',
            'Radiobiologi',
            NULL,
            '571.45 Radiobiologi',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '571.4' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Biologi"},{"type":"note","text":"Radiasi biologi masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 570-579.pdf","page":3,"raw_title":"571.45 Radiobiologi"}]'::jsonb,
            3,
            'Radiasi biologi masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '571.49'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '571.49',
            'Biofisika Lingkungan',
            NULL,
            '571.49 Biofisika Lingkungan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '571.4' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Biologi"}]'::jsonb,
            '[{"file":"Kelas 570-579.pdf","page":3,"raw_title":"571.49 Biofisika Lingkungan"}]'::jsonb,
            3,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '571.64'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '571.64',
            'Membran',
            NULL,
            '571.64 Membran',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '571.6' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Biologi"}]'::jsonb,
            '[{"file":"Kelas 570-579.pdf","page":4,"raw_title":"571.64 Membran"}]'::jsonb,
            4,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '571.65'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '571.65',
            'Sitoplasma',
            NULL,
            '571.65 Sitoplasma',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '571.6' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Biologi"}]'::jsonb,
            '[{"file":"Kelas 570-579.pdf","page":4,"raw_title":"571.65 Sitoplasma"}]'::jsonb,
            4,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '571.66'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '571.66',
            'Nukleus, Inti Sel',
            NULL,
            '571.66 Nukleus, Inti Sel',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '571.6' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Biologi"},{"type":"note","text":"Nukleoplasma masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 570-579.pdf","page":4,"raw_title":"571.66 Nukleus, Inti Sel"}]'::jsonb,
            4,
            'Nukleoplasma masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '571.67'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '571.67',
            'Gerakan Sel, Pergerakan Sel',
            NULL,
            '571.67 Gerakan Sel, Pergerakan Sel',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '571.6' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Biologi"}]'::jsonb,
            '[{"file":"Kelas 570-579.pdf","page":4,"raw_title":"571.67 Gerakan Sel, Pergerakan Sel"}]'::jsonb,
            4,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '571.68'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '571.68',
            'Dinding Sel',
            NULL,
            '571.68 Dinding Sel',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '571.6' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Biologi"}]'::jsonb,
            '[{"file":"Kelas 570-579.pdf","page":4,"raw_title":"571.68 Dinding Sel"}]'::jsonb,
            4,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '571.71'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '571.71',
            'Kontrol Biologikal Hewan',
            NULL,
            '571.71 Kontrol Biologikal Hewan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '571.7' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Biologi"}]'::jsonb,
            '[{"file":"Kelas 570-579.pdf","page":4,"raw_title":"571.71 Kontrol Biologikal Hewan"}]'::jsonb,
            4,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '571.72'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '571.72',
            'Kontrol Biologikal Tumbuhan dan Kontrol Biologikal Mikroorganisme',
            NULL,
            '571.72 Kontrol Biologikal Tumbuhan dan Kontrol Biologikal Mikroorganisme',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '571.7' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Biologi"},{"type":"note","text":"Kontrol biologikal tanaman dan kontrol biologikal mikroorganisme masuk ke kelas ini."},{"type":"exclusion_note","text":"Jangan digunakan untuk karya komprehensif tentang mikroorganisme; kelaskan di 579."}]'::jsonb,
            '[{"file":"Kelas 570-579.pdf","page":4,"raw_title":"571.72 Kontrol Biologikal Tumbuhan dan Kontrol Biologikal Mikroorganisme"}]'::jsonb,
            4,
            'Kontrol biologikal tanaman dan kontrol biologikal mikroorganisme masuk ke kelas ini.
Jangan digunakan untuk karya komprehensif tentang mikroorganisme; kelaskan di 579.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '571.74'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '571.74',
            'Hormon',
            NULL,
            '571.74 Hormon',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '571.7' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Biologi"},{"type":"note","text":"Karya komprehensif tentang hormon masuk ke kelas ini."},{"type":"note","text":"Begitu juga hormon hewan, hormon binatang."}]'::jsonb,
            '[{"file":"Kelas 570-579.pdf","page":4,"raw_title":"571.74 Hormon"}]'::jsonb,
            4,
            'Karya komprehensif tentang hormon masuk ke kelas ini.
Begitu juga hormon hewan, hormon binatang.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '571.75'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '571.75',
            'Keseimbangan Homeostatis dan Keseimbangan Fisiologis',
            NULL,
            '571.75 Keseimbangan Homeostatis dan Keseimbangan Fisiologis',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '571.7' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Biologi"},{"type":"note","text":"Keseimbangan elektrolik, keseimbangan cairan masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 570-579.pdf","page":5,"raw_title":"571.75 Keseimbangan Homeostatis dan Keseimbangan Fisiologis"}]'::jsonb,
            5,
            'Keseimbangan elektrolik, keseimbangan cairan masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '571.76'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '571.76',
            'Temperatur Tubuh, Suhu Tubuh',
            NULL,
            '571.76 Temperatur Tubuh, Suhu Tubuh',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '571.7' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Biologi"},{"type":"note","text":"Homoiothermy, poikilothermy masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 570-579.pdf","page":5,"raw_title":"571.76 Temperatur Tubuh, Suhu Tubuh"}]'::jsonb,
            5,
            'Homoiothermy, poikilothermy masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '571.77'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '571.77',
            'Bioritme, Bioritmik',
            NULL,
            '571.77 Bioritme, Bioritmik',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '571.7' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Biologi"},{"type":"note","text":"Kronobiologi masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 570-579.pdf","page":5,"raw_title":"571.77 Bioritme, Bioritmik"}]'::jsonb,
            5,
            'Kronobiologi masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '571.78'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '571.78',
            'Dormansi, Waktu Istirahat Tumbuhan dan Hewan',
            NULL,
            '571.78 Dormansi, Waktu Istirahat Tumbuhan dan Hewan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '571.7' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Biologi"}]'::jsonb,
            '[{"file":"Kelas 570-579.pdf","page":5,"raw_title":"571.78 Dormansi, Waktu Istirahat Tumbuhan dan Hewan"}]'::jsonb,
            5,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '571.79'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '571.79',
            'Sekresi',
            NULL,
            '571.79 Sekresi',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '571.7' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Biologi"},{"type":"note","text":"Sekresi: proses pengeluaran getah, darah, dan sejenisnya dari tumbuhan maupun hewan."}]'::jsonb,
            '[{"file":"Kelas 570-579.pdf","page":5,"raw_title":"571.79 Sekresi"}]'::jsonb,
            5,
            'Sekresi: proses pengeluaran getah, darah, dan sejenisnya dari tumbuhan maupun hewan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '571.81'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '571.81',
            'Reproduksi Hewan dan Pertumbuhan Hewan',
            NULL,
            '571.81 Reproduksi Hewan dan Pertumbuhan Hewan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '571.8' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Biologi"}]'::jsonb,
            '[{"file":"Kelas 570-579.pdf","page":5,"raw_title":"571.81 Reproduksi Hewan dan Pertumbuhan Hewan"}]'::jsonb,
            5,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '571.82'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '571.82',
            'Reproduksi Tumbuhan dan Pertumbuhan Tumbuhan, Reproduksi Mikroorganisme dan Pertumbuhan Mikroorganisme',
            NULL,
            '571.82 Reproduksi Tumbuhan dan Pertumbuhan Tumbuhan, Reproduksi Mikroorganisme dan Pertumbuhan Mikroorganisme',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '571.8' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Biologi"},{"type":"exclusion_note","text":"Jangan digunakan untuk karya komprehensif tentang mikroorganisme; kelaskan di 579."}]'::jsonb,
            '[{"file":"Kelas 570-579.pdf","page":5,"raw_title":"571.82 Reproduksi Tumbuhan dan Pertumbuhan Tumbuhan, Reproduksi Mikroorganisme dan Pertumbuhan Mikroorganisme"}]'::jsonb,
            5,
            'Jangan digunakan untuk karya komprehensif tentang mikroorganisme; kelaskan di 579.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '571.84'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '571.84',
            'Reproduksi Sel dan Pertumbuhan Sel',
            NULL,
            '571.84 Reproduksi Sel dan Pertumbuhan Sel',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '571.8' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Biologi"},{"type":"exclusion_note","text":"Jangan digunakan untuk pertumbuhan sel saja; kelaskan di 571.849."}]'::jsonb,
            '[{"file":"Kelas 570-579.pdf","page":6,"raw_title":"571.84 Reproduksi Sel dan Pertumbuhan Sel"}]'::jsonb,
            6,
            'Jangan digunakan untuk pertumbuhan sel saja; kelaskan di 571.849.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '571.85'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '571.85',
            'Genetika Perkembangan',
            NULL,
            '571.85 Genetika Perkembangan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '571.8' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Biologi"},{"type":"exclusion_note","text":"Jangan digunakan untuk karya interdisipliner tentang genetika; kelaskan di 576.5."}]'::jsonb,
            '[{"file":"Kelas 570-579.pdf","page":6,"raw_title":"571.85 Genetika Perkembangan"}]'::jsonb,
            6,
            'Jangan digunakan untuk karya interdisipliner tentang genetika; kelaskan di 576.5.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '571.86'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '571.86',
            'Embriologi',
            NULL,
            '571.86 Embriologi',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '571.8' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Biologi"},{"type":"note","text":"Embriologi: ilmu yang mempelajari embrio dan janin."},{"type":"note","text":"Zigot masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 570-579.pdf","page":6,"raw_title":"571.86 Embriologi"}]'::jsonb,
            6,
            'Embriologi: ilmu yang mempelajari embrio dan janin.
Zigot masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '571.89'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '571.89',
            'Reproduksi Vegetatif, Kloning',
            NULL,
            '571.89 Reproduksi Vegetatif, Kloning',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '571.8' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Biologi"},{"type":"note","text":"Reproduksi aseksual masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 570-579.pdf","page":7,"raw_title":"571.89 Reproduksi Vegetatif, Kloning"}]'::jsonb,
            7,
            'Reproduksi aseksual masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '571.91'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '571.91',
            'Penyakit pada Hewan, Penyakit pada Binatang',
            NULL,
            '571.91 Penyakit pada Hewan, Penyakit pada Binatang',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '571.9' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Biologi"}]'::jsonb,
            '[{"file":"Kelas 570-579.pdf","page":7,"raw_title":"571.91 Penyakit pada Hewan, Penyakit pada Binatang"}]'::jsonb,
            7,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '571.92'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '571.92',
            'Penyakit pada Tumbuhan, Penyakit pada Tanaman',
            NULL,
            '571.92 Penyakit pada Tumbuhan, Penyakit pada Tanaman',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '571.9' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Biologi"}]'::jsonb,
            '[{"file":"Kelas 570-579.pdf","page":7,"raw_title":"571.92 Penyakit pada Tumbuhan, Penyakit pada Tanaman"}]'::jsonb,
            7,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '571.94'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '571.94',
            'Patologikal Biokimia',
            NULL,
            '571.94 Patologikal Biokimia',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '571.9' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Biologi"},{"type":"exclusion_note","text":"Jangan digunakan untuk biokimia ditinjau dari segi biologi; kelaskan di 572."},{"type":"exclusion_note","text":"Jangan digunakan untuk biokimia ditinjau dari segi ilmu kedokteran; kelaskan di 612.015."}]'::jsonb,
            '[{"file":"Kelas 570-579.pdf","page":7,"raw_title":"571.94 Patologikal Biokimia"}]'::jsonb,
            7,
            'Jangan digunakan untuk biokimia ditinjau dari segi biologi; kelaskan di 572.
Jangan digunakan untuk biokimia ditinjau dari segi ilmu kedokteran; kelaskan di 612.015.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '571.95'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '571.95',
            'Toksikologi pada Hewan dan Tumbuhan',
            NULL,
            '571.95 Toksikologi pada Hewan dan Tumbuhan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '571.9' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Biologi"},{"type":"note","text":"Toksikologi pada binatang dan tanaman masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 570-579.pdf","page":7,"raw_title":"571.95 Toksikologi pada Hewan dan Tumbuhan"}]'::jsonb,
            7,
            'Toksikologi pada binatang dan tanaman masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '571.96'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '571.96',
            'Kekebalan Tubuh, Imunitas, Imunologi',
            NULL,
            '571.96 Kekebalan Tubuh, Imunitas, Imunologi',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '571.9' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Biologi"},{"type":"note","text":"Imunologi: ilmu yang mempelajari kekebalan terhadap penyakit."},{"type":"note","text":"Resistensi penyakit, sistem imun, antibodi, imunobiologi, antigen, leukosit, limfosit masuk ke kelas ini."},{"type":"note","text":"Begitu juga sistem kekebalan tubuh."}]'::jsonb,
            '[{"file":"Kelas 570-579.pdf","page":8,"raw_title":"571.96 Kekebalan Tubuh, Imunitas, Imunologi"}]'::jsonb,
            8,
            'Imunologi: ilmu yang mempelajari kekebalan terhadap penyakit.
Resistensi penyakit, sistem imun, antibodi, imunobiologi, antigen, leukosit, limfosit masuk ke kelas ini.
Begitu juga sistem kekebalan tubuh.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '571.97'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '571.97',
            'Aneka Ragam Penyakit pada Hewan dan Tumbuhan',
            NULL,
            '571.97 Aneka Ragam Penyakit pada Hewan dan Tumbuhan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '571.9' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Biologi"},{"type":"note","text":"Penyakit yang disebabkan oleh mikroorganisme dan jamur masuk ke kelas ini."},{"type":"note","text":"Begitu juga penyakit parasitik."}]'::jsonb,
            '[{"file":"Kelas 570-579.pdf","page":8,"raw_title":"571.97 Aneka Ragam Penyakit pada Hewan dan Tumbuhan"}]'::jsonb,
            8,
            'Penyakit yang disebabkan oleh mikroorganisme dan jamur masuk ke kelas ini.
Begitu juga penyakit parasitik.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '571.98'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '571.98',
            'Penyakit yang Disebabkan oleh Infeksi',
            NULL,
            '571.98 Penyakit yang Disebabkan oleh Infeksi',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '571.9' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Biologi"}]'::jsonb,
            '[{"file":"Kelas 570-579.pdf","page":8,"raw_title":"571.98 Penyakit yang Disebabkan oleh Infeksi"}]'::jsonb,
            8,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '571.499'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '571.499',
            'Biofisika Extraterrestrial',
            NULL,
            '571.499 Biofisika Extraterrestrial',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '571.49' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Biologi"},{"type":"note","text":"Bioastronotika masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 570-579.pdf","page":3,"raw_title":"571.499 Biofisika Extraterrestrial"}]'::jsonb,
            3,
            'Bioastronotika masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '571.538'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '571.538',
            'Kultur Jaringan',
            NULL,
            '571.538 Kultur Jaringan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '571.5' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Biologi"}]'::jsonb,
            '[{"file":"Kelas 570-579.pdf","page":3,"raw_title":"571.538 Kultur Jaringan"}]'::jsonb,
            3,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '571.844'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '571.844',
            'Pembagian Sel',
            NULL,
            '571.844 Pembagian Sel',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '571.84' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Biologi"},{"type":"note","text":"Mitosis masuk ke kelas ini."},{"type":"note","text":"Begitu juga sentromer, kromatid."}]'::jsonb,
            '[{"file":"Kelas 570-579.pdf","page":6,"raw_title":"571.844 Pembagian Sel"}]'::jsonb,
            6,
            'Mitosis masuk ke kelas ini.
Begitu juga sentromer, kromatid.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '571.845'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '571.845',
            'Gametogenesis',
            NULL,
            '571.845 Gametogenesis',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '571.84' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Biologi"},{"type":"note","text":"Meiosis, kuman, sel telur masuk ke kelas ini."},{"type":"note","text":"Begitu juga perkembangan kuman."}]'::jsonb,
            '[{"file":"Kelas 570-579.pdf","page":6,"raw_title":"571.845 Gametogenesis"}]'::jsonb,
            6,
            'Meiosis, kuman, sel telur masuk ke kelas ini.
Begitu juga perkembangan kuman.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '571.847'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '571.847',
            'Sporulasi',
            NULL,
            '571.847 Sporulasi',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '571.84' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Biologi"}]'::jsonb,
            '[{"file":"Kelas 570-579.pdf","page":6,"raw_title":"571.847 Sporulasi"}]'::jsonb,
            6,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '571.849'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '571.849',
            'Pertumbuhan Sel, Perkembangan Sel',
            NULL,
            '571.849 Pertumbuhan Sel, Perkembangan Sel',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '571.84' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Biologi"}]'::jsonb,
            '[{"file":"Kelas 570-579.pdf","page":6,"raw_title":"571.849 Pertumbuhan Sel, Perkembangan Sel"}]'::jsonb,
            6,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '571.864'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '571.864',
            'Fertilitas, Kesuburan Reproduksi',
            NULL,
            '571.864 Fertilitas, Kesuburan Reproduksi',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '571.86' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Biologi"},{"type":"note","text":"Ketidaksuburan/infertilitas masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 570-579.pdf","page":6,"raw_title":"571.864 Fertilitas, Kesuburan Reproduksi"}]'::jsonb,
            6,
            'Ketidaksuburan/infertilitas masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '571.876'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '571.876',
            'Larva, Metamorfosis, Metamorfosa',
            NULL,
            '571.876 Larva, Metamorfosis, Metamorfosa',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '571.8' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Biologi"},{"type":"note","text":"Karya komprehensif tentang metamorfosis masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 570-579.pdf","page":7,"raw_title":"571.876 Larva, Metamorfosis, Metamorfosa"}]'::jsonb,
            7,
            'Karya komprehensif tentang metamorfosis masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '571.884'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '571.884',
            'Metagenesis',
            NULL,
            '571.884 Metagenesis',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '571.8' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Biologi"}]'::jsonb,
            '[{"file":"Kelas 570-579.pdf","page":7,"raw_title":"571.884 Metagenesis"}]'::jsonb,
            7,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '571.886'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '571.886',
            'Hermaprodit',
            NULL,
            '571.886 Hermaprodit',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '571.8' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Biologi"}]'::jsonb,
            '[{"file":"Kelas 570-579.pdf","page":7,"raw_title":"571.886 Hermaprodit"}]'::jsonb,
            7,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '571.887'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '571.887',
            'Partenogenesis',
            NULL,
            '571.887 Partenogenesis',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '571.8' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Biologi"}]'::jsonb,
            '[{"file":"Kelas 570-579.pdf","page":7,"raw_title":"571.887 Partenogenesis"}]'::jsonb,
            7,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '571.972'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '571.972',
            'Alergi',
            NULL,
            '571.972 Alergi',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '571.97' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Biologi"},{"type":"note","text":"Alergi pada hewan, alergi pada binatang, alergi pada tumbuhan, alergi pada tanaman masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 570-579.pdf","page":8,"raw_title":"571.972 Alergi"}]'::jsonb,
            8,
            'Alergi pada hewan, alergi pada binatang, alergi pada tumbuhan, alergi pada tanaman masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '571.992'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '571.992',
            'Penyakit yang Disebabkan oleh Virus',
            NULL,
            '571.992 Penyakit yang Disebabkan oleh Virus',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '571.9' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Biologi"},{"type":"exclusion_note","text":"Jangan digunakan untuk karya komprehensif tentang virus; kelaskan di 579.2."}]'::jsonb,
            '[{"file":"Kelas 570-579.pdf","page":8,"raw_title":"571.992 Penyakit yang Disebabkan oleh Virus"}]'::jsonb,
            8,
            'Jangan digunakan untuk karya komprehensif tentang virus; kelaskan di 579.2.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '571.993'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '571.993',
            'Penyakit yang Disebabkan oleh Bakteri',
            NULL,
            '571.993 Penyakit yang Disebabkan oleh Bakteri',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '571.9' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Biologi"},{"type":"exclusion_note","text":"Jangan digunakan untuk karya komprehensif tentang bakteri; kelaskan di 579.3."}]'::jsonb,
            '[{"file":"Kelas 570-579.pdf","page":8,"raw_title":"571.993 Penyakit yang Disebabkan oleh Bakteri"}]'::jsonb,
            8,
            'Jangan digunakan untuk karya komprehensif tentang bakteri; kelaskan di 579.3.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '571.8374'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '571.8374',
            'Hormon Pertumbuhan',
            NULL,
            '571.8374 Hormon Pertumbuhan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '571.8' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Biologi"}]'::jsonb,
            '[{"file":"Kelas 570-579.pdf","page":5,"raw_title":"571.8374 Hormon Pertumbuhan"}]'::jsonb,
            5,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '571.8452'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '571.8452',
            'Palinologi',
            NULL,
            '571.8452 Palinologi',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '571.845' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Biologi"},{"type":"note","text":"Palinologi: ilmu pengetahuan yang mempelajari pollen, serbuk sari, dan spora."}]'::jsonb,
            '[{"file":"Kelas 570-579.pdf","page":6,"raw_title":"571.8452 Palinologi"}]'::jsonb,
            6,
            'Palinologi: ilmu pengetahuan yang mempelajari pollen, serbuk sari, dan spora.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '572.45'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '572.45',
            'Biosintesis',
            NULL,
            '572.45 Biosintesis',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '572.4' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Biologi"},{"type":"note","text":"Anabolisme masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 570-579.pdf","page":9,"raw_title":"572.45 Biosintesis"}]'::jsonb,
            9,
            'Anabolisme masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '572.46'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '572.46',
            'Fotosintesis, Fotosintesa',
            NULL,
            '572.46 Fotosintesis, Fotosintesa',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '572.4' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Biologi"},{"type":"note","text":"Klorofil masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 570-579.pdf","page":9,"raw_title":"572.46 Fotosintesis, Fotosintesa"}]'::jsonb,
            9,
            'Klorofil masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '572.48'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '572.48',
            'Katabolisme',
            NULL,
            '572.48 Katabolisme',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '572.4' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Biologi"}]'::jsonb,
            '[{"file":"Kelas 570-579.pdf","page":9,"raw_title":"572.48 Katabolisme"}]'::jsonb,
            9,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '572.51'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '572.51',
            'Kimia Bioinorganik',
            NULL,
            '572.51 Kimia Bioinorganik',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '572.5' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Biologi"},{"type":"note","text":"Biomineralisasi masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 570-579.pdf","page":9,"raw_title":"572.51 Kimia Bioinorganik"}]'::jsonb,
            9,
            'Biomineralisasi masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '572.53'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '572.53',
            'Oksigen',
            NULL,
            '572.53 Oksigen',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '572.5' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Biologi"}]'::jsonb,
            '[{"file":"Kelas 570-579.pdf","page":9,"raw_title":"572.53 Oksigen"}]'::jsonb,
            9,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '572.54'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '572.54',
            'Nitrogen',
            NULL,
            '572.54 Nitrogen',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '572.5' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Biologi"}]'::jsonb,
            '[{"file":"Kelas 570-579.pdf","page":9,"raw_title":"572.54 Nitrogen"}]'::jsonb,
            9,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '572.56'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '572.56',
            'Karbohidrat',
            NULL,
            '572.56 Karbohidrat',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '572.5' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Biologi"},{"type":"note","text":"Karya komprehensif tentang karbohidrat masuk ke kelas ini."},{"type":"note","text":"Begitu juga gula, glukosa, getah."}]'::jsonb,
            '[{"file":"Kelas 570-579.pdf","page":9,"raw_title":"572.56 Karbohidrat"}]'::jsonb,
            9,
            'Karya komprehensif tentang karbohidrat masuk ke kelas ini.
Begitu juga gula, glukosa, getah.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '572.57'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '572.57',
            'Lipid',
            NULL,
            '572.57 Lipid',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '572.5' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Biologi"},{"type":"note","text":"Lilin, lemak, asam lemak, steroid masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 570-579.pdf","page":9,"raw_title":"572.57 Lipid"}]'::jsonb,
            9,
            'Lilin, lemak, asam lemak, steroid masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '572.58'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '572.58',
            'Vitamin',
            NULL,
            '572.58 Vitamin',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '572.5' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Biologi"},{"type":"note","text":"Karya komprehensif tentang vitamin-vitamin masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 570-579.pdf","page":10,"raw_title":"572.58 Vitamin"}]'::jsonb,
            10,
            'Karya komprehensif tentang vitamin-vitamin masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '572.59'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '572.59',
            'Pigmen',
            NULL,
            '572.59 Pigmen',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '572.5' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Biologi"},{"type":"note","text":"Karya komprehensif tentang pigmen masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 570-579.pdf","page":10,"raw_title":"572.59 Pigmen"}]'::jsonb,
            10,
            'Karya komprehensif tentang pigmen masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '572.65'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '572.65',
            'Komponen Protein',
            NULL,
            '572.65 Komponen Protein',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '572.6' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Biologi"},{"type":"note","text":"Asam amino, peptida, polipeptida masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 570-579.pdf","page":10,"raw_title":"572.65 Komponen Protein"}]'::jsonb,
            10,
            'Asam amino, peptida, polipeptida masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '572.66'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '572.66',
            'Protein Sederhana',
            NULL,
            '572.66 Protein Sederhana',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '572.6' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Biologi"},{"type":"note","text":"Albumin, globulin, histones masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 570-579.pdf","page":10,"raw_title":"572.66 Protein Sederhana"}]'::jsonb,
            10,
            'Albumin, globulin, histones masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '572.67'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '572.67',
            'Protein Struktural',
            NULL,
            '572.67 Protein Struktural',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '572.6' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Biologi"},{"type":"note","text":"Kolagen, skleroprotein masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 570-579.pdf","page":10,"raw_title":"572.67 Protein Struktural"}]'::jsonb,
            10,
            'Kolagen, skleroprotein masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '572.68'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '572.68',
            'Protein Terkonjugasi',
            NULL,
            '572.68 Protein Terkonjugasi',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '572.6' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Biologi"},{"type":"note","text":"Kromoprotein, glikoprotein, lipoprotein, fosfoprotein masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 570-579.pdf","page":10,"raw_title":"572.68 Protein Terkonjugasi"}]'::jsonb,
            10,
            'Kromoprotein, glikoprotein, lipoprotein, fosfoprotein masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '572.69'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '572.69',
            'Protein Bioaktif, Bioaktif Protein',
            NULL,
            '572.69 Protein Bioaktif, Bioaktif Protein',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '572.6' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Biologi"}]'::jsonb,
            '[{"file":"Kelas 570-579.pdf","page":10,"raw_title":"572.69 Protein Bioaktif, Bioaktif Protein"}]'::jsonb,
            10,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '572.86'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '572.86',
            'DNA, Asam Deoksiribonukleat',
            NULL,
            '572.86 DNA, Asam Deoksiribonukleat',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '572.8' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Biologi"},{"type":"note","text":"DNA: susuna kimia dalam sel-sel yang membawa informasi genetika."},{"type":"note","text":"Kromosomal DNA, kodon, gen, genom masuk ke kelas ini."},{"type":"note","text":"Begitu juga biosintesis DNA, replika genetika."},{"type":"exclusion_note","text":"Jangan digunakan untuk DNA manusia, kelaskan di 611.018166."}]'::jsonb,
            '[{"file":"Kelas 570-579.pdf","page":11,"raw_title":"572.86 DNA, Asam Deoksiribonukleat"}]'::jsonb,
            11,
            'DNA: susuna kimia dalam sel-sel yang membawa informasi genetika.
Kromosomal DNA, kodon, gen, genom masuk ke kelas ini.
Begitu juga biosintesis DNA, replika genetika.
Jangan digunakan untuk DNA manusia, kelaskan di 611.018166.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '572.87'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '572.87',
            'Kromosom',
            NULL,
            '572.87 Kromosom',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '572.8' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Biologi"},{"type":"note","text":"Kromatin, nukleosom, struktur kromosom masuk ke kelas ini."},{"type":"exclusion_note","text":"Jangan digunakan untuk kromosom manusia, kelaskan di 611.018167."}]'::jsonb,
            '[{"file":"Kelas 570-579.pdf","page":11,"raw_title":"572.87 Kromosom"}]'::jsonb,
            11,
            'Kromatin, nukleosom, struktur kromosom masuk ke kelas ini.
Jangan digunakan untuk kromosom manusia, kelaskan di 611.018167.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '572.88'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '572.88',
            'RNA, Asam Ribonukleik',
            NULL,
            '572.88 RNA, Asam Ribonukleik',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '572.8' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Biologi"},{"type":"note","text":"RNA: unsur kimia yang terdapat dalam semua sel-sel hidup."},{"type":"note","text":"Biosintesis RNA, transfer RNA masuk ke kelas ini."},{"type":"note","text":"Sistem Fisiologi Spesifik pada Hewan"}]'::jsonb,
            '[{"file":"Kelas 570-579.pdf","page":11,"raw_title":"572.88 RNA, Asam Ribonukleik"}]'::jsonb,
            11,
            'RNA: unsur kimia yang terdapat dalam semua sel-sel hidup.
Biosintesis RNA, transfer RNA masuk ke kelas ini.
Sistem Fisiologi Spesifik pada Hewan'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '572.565'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '572.565',
            'Insulin',
            NULL,
            '572.565 Insulin',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '572.56' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Biologi"},{"type":"note","text":"Karya komprehensif tentang insulin masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 570-579.pdf","page":9,"raw_title":"572.565 Insulin"}]'::jsonb,
            9,
            'Karya komprehensif tentang insulin masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '572.5795'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '572.5795',
            'Kolesterol',
            NULL,
            '572.5795 Kolesterol',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '572.57' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Biologi"},{"type":"note","text":"Sterol masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 570-579.pdf","page":9,"raw_title":"572.5795 Kolesterol"}]'::jsonb,
            9,
            'Sterol masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '572.8633'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '572.8633',
            'Kode Genetik',
            NULL,
            '572.8633 Kode Genetik',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '572.86' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Biologi"},{"type":"exclusion_note","text":"Jangan digunakan untuk kode genetik manusia, kelaskan di 611.018166."}]'::jsonb,
            '[{"file":"Kelas 570-579.pdf","page":11,"raw_title":"572.8633 Kode Genetik"}]'::jsonb,
            11,
            'Jangan digunakan untuk kode genetik manusia, kelaskan di 611.018166.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '575.46'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '575.46',
            'Kayu',
            NULL,
            '575.46 Kayu',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '575.4' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Biologi"},{"type":"note","text":"Karya komprehensif tentang kayu masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 570-579.pdf","page":13,"raw_title":"575.46 Kayu"}]'::jsonb,
            13,
            'Karya komprehensif tentang kayu masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '576.52'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '576.52',
            'Hukum Genetika, Hukum Genetik',
            NULL,
            '576.52 Hukum Genetika, Hukum Genetik',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '576.5' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Biologi"},{"type":"note","text":"Hukum Mendel masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 570-579.pdf","page":14,"raw_title":"576.52 Hukum Genetika, Hukum Genetik"}]'::jsonb,
            14,
            'Hukum Mendel masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '576.53'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '576.53',
            'Genotypes, Phenotypes',
            NULL,
            '576.53 Genotypes, Phenotypes',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '576.5' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Biologi"},{"type":"note","text":"Genotypes: susunan khusus suatu gen yang dimiliki setiap organisme."},{"type":"note","text":"Phenotypes: ciri-ciri fisik suatu organisme yang diakibatkan pengaruh lingkungan."}]'::jsonb,
            '[{"file":"Kelas 570-579.pdf","page":14,"raw_title":"576.53 Genotypes, Phenotypes"}]'::jsonb,
            14,
            'Genotypes: susunan khusus suatu gen yang dimiliki setiap organisme.
Phenotypes: ciri-ciri fisik suatu organisme yang diakibatkan pengaruh lingkungan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '576.54'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '576.54',
            'Variasi Genetika',
            NULL,
            '576.54 Variasi Genetika',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '576.5' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Biologi"},{"type":"note","text":"Mutagen, mutasi gen, genetika ekologikal masuk ke kelas ini."},{"type":"note","text":"Begitu juga rekayasa genetika."}]'::jsonb,
            '[{"file":"Kelas 570-579.pdf","page":14,"raw_title":"576.54 Variasi Genetika"}]'::jsonb,
            14,
            'Mutagen, mutasi gen, genetika ekologikal masuk ke kelas ini.
Begitu juga rekayasa genetika.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '576.58'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '576.58',
            'Genetika Populasi',
            NULL,
            '576.58 Genetika Populasi',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '576.5' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Biologi"}]'::jsonb,
            '[{"file":"Kelas 570-579.pdf","page":14,"raw_title":"576.58 Genetika Populasi"}]'::jsonb,
            14,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '576.82'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '576.82',
            'Teori Evolusi',
            NULL,
            '576.82 Teori Evolusi',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '576.8' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Biologi"},{"type":"note","text":"Teori Darwin, Darwinisme, teori asal-usul manusia, teori seleksi alam masuk ke kelas ini."},{"type":"note","text":"Begitu juga Teori Lamarckian."}]'::jsonb,
            '[{"file":"Kelas 570-579.pdf","page":14,"raw_title":"576.82 Teori Evolusi"}]'::jsonb,
            14,
            'Teori Darwin, Darwinisme, teori asal-usul manusia, teori seleksi alam masuk ke kelas ini.
Begitu juga Teori Lamarckian.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '576.83'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '576.83',
            'Teori Asal-usul Kehidupan',
            NULL,
            '576.83 Teori Asal-usul Kehidupan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '576.8' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Biologi"},{"type":"note","text":"Astrobiologi masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 570-579.pdf","page":15,"raw_title":"576.83 Teori Asal-usul Kehidupan"}]'::jsonb,
            15,
            'Astrobiologi masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '576.84'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '576.84',
            'Siklus Evolusi',
            NULL,
            '576.84 Siklus Evolusi',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '576.8' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Biologi"},{"type":"note","text":"Punah, teori kepunahan masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 570-579.pdf","page":15,"raw_title":"576.84 Siklus Evolusi"}]'::jsonb,
            15,
            'Punah, teori kepunahan masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '576.85'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '576.85',
            'Faktor-faktor yang Menyebabkan Evolusi',
            NULL,
            '576.85 Faktor-faktor yang Menyebabkan Evolusi',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '576.8' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Biologi"}]'::jsonb,
            '[{"file":"Kelas 570-579.pdf","page":15,"raw_title":"576.85 Faktor-faktor yang Menyebabkan Evolusi"}]'::jsonb,
            15,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '576.86'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '576.86',
            'Spesiasi Evolusi',
            NULL,
            '576.86 Spesiasi Evolusi',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '576.8' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Biologi"}]'::jsonb,
            '[{"file":"Kelas 570-579.pdf","page":15,"raw_title":"576.86 Spesiasi Evolusi"}]'::jsonb,
            15,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '576.87'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '576.87',
            'Koevolusi',
            NULL,
            '576.87 Koevolusi',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '576.8' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Biologi"}]'::jsonb,
            '[{"file":"Kelas 570-579.pdf","page":15,"raw_title":"576.87 Koevolusi"}]'::jsonb,
            15,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '576.88'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '576.88',
            'Filogeni',
            NULL,
            '576.88 Filogeni',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '576.8' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Biologi"},{"type":"note","text":"Ekologi"}]'::jsonb,
            '[{"file":"Kelas 570-579.pdf","page":15,"raw_title":"576.88 Filogeni"}]'::jsonb,
            15,
            'Ekologi'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '577.13'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '577.13',
            'Bioenergetika Ekologikal, Fisika Ekologi',
            NULL,
            '577.13 Bioenergetika Ekologikal, Fisika Ekologi',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '577.1' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Biologi"}]'::jsonb,
            '[{"file":"Kelas 570-579.pdf","page":16,"raw_title":"577.13 Bioenergetika Ekologikal, Fisika Ekologi"}]'::jsonb,
            16,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '577.14'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '577.14',
            'Kimia Lingkungan',
            NULL,
            '577.14 Kimia Lingkungan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '577.1' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Biologi"},{"type":"note","text":"Biogeokimia masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 570-579.pdf","page":16,"raw_title":"577.14 Kimia Lingkungan"}]'::jsonb,
            16,
            'Biogeokimia masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '577.16'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '577.16',
            'Rantai Makanan',
            NULL,
            '577.16 Rantai Makanan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '577.1' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Biologi"}]'::jsonb,
            '[{"file":"Kelas 570-579.pdf","page":16,"raw_title":"577.16 Rantai Makanan"}]'::jsonb,
            16,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '577.22'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '577.22',
            'Biometeorologi, Bioklimatologi',
            NULL,
            '577.22 Biometeorologi, Bioklimatologi',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '577.2' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Biologi"}]'::jsonb,
            '[{"file":"Kelas 570-579.pdf","page":17,"raw_title":"577.22 Biometeorologi, Bioklimatologi"}]'::jsonb,
            17,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '577.072'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '577.072',
            'Riset Penelitian Ekologi',
            NULL,
            '577.072 Riset Penelitian Ekologi',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '577.07' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Biologi"},{"type":"note","text":"Eksperimen ekologi, percobaan ekologi masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 570-579.pdf","page":16,"raw_title":"577.072 Riset Penelitian Ekologi"}]'::jsonb,
            16,
            'Eksperimen ekologi, percobaan ekologi masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '577.75'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '577.75',
            'Ekologi di Samudra Indonesia',
            NULL,
            '577.75 Ekologi di Samudra Indonesia',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '577.7' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Biologi"},{"type":"note","text":"Ekologi di Samudra Hindia."}]'::jsonb,
            '[{"file":"Kelas 570-579.pdf","page":18,"raw_title":"577.75 Ekologi di Samudra Indonesia"}]'::jsonb,
            18,
            'Ekologi di Samudra Hindia.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '577.76'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '577.76',
            'Ekologi Permukaan Laut',
            NULL,
            '577.76 Ekologi Permukaan Laut',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '577.7' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Biologi"}]'::jsonb,
            '[{"file":"Kelas 570-579.pdf","page":18,"raw_title":"577.76 Ekologi Permukaan Laut"}]'::jsonb,
            18,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '577.77'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '577.77',
            'Ekologi Dasar Laut',
            NULL,
            '577.77 Ekologi Dasar Laut',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '577.7' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Biologi"}]'::jsonb,
            '[{"file":"Kelas 570-579.pdf","page":18,"raw_title":"577.77 Ekologi Dasar Laut"}]'::jsonb,
            18,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '577.78'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '577.78',
            'Ekologi Laguna',
            NULL,
            '577.78 Ekologi Laguna',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '577.7' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Biologi"},{"type":"note","text":"Ekologi sublittoral masuk ke kelas ini."},{"type":"note","text":"Begitu juga karya komprehensif tentang laguna."}]'::jsonb,
            '[{"file":"Kelas 570-579.pdf","page":18,"raw_title":"577.78 Ekologi Laguna"}]'::jsonb,
            18,
            'Ekologi sublittoral masuk ke kelas ini.
Begitu juga karya komprehensif tentang laguna.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '577.79'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '577.79',
            'Ekologi Laut Dalam',
            NULL,
            '577.79 Ekologi Laut Dalam',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '577.7' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Biologi"},{"type":"note","text":"Ekologi zona abbysal masuk ke kelas ini."},{"type":"note","text":"Begitu juga ekologi lubang hidrotermal dalam laut."}]'::jsonb,
            '[{"file":"Kelas 570-579.pdf","page":18,"raw_title":"577.79 Ekologi Laut Dalam"}]'::jsonb,
            18,
            'Ekologi zona abbysal masuk ke kelas ini.
Begitu juga ekologi lubang hidrotermal dalam laut.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '577.82'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '577.82',
            'Komunitas Ekologikal',
            NULL,
            '577.82 Komunitas Ekologikal',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '577.8' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Biologi"}]'::jsonb,
            '[{"file":"Kelas 570-579.pdf","page":19,"raw_title":"577.82 Komunitas Ekologikal"}]'::jsonb,
            19,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '577.83'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '577.83',
            'Kompetisi Ekologikal',
            NULL,
            '577.83 Kompetisi Ekologikal',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '577.8' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Biologi"}]'::jsonb,
            '[{"file":"Kelas 570-579.pdf","page":19,"raw_title":"577.83 Kompetisi Ekologikal"}]'::jsonb,
            19,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '577.85'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '577.85',
            'Simbiosis',
            NULL,
            '577.85 Simbiosis',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '577.8' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Biologi"},{"type":"note","text":"Simbiosis mutualisme, simbiosis parasitisme masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 570-579.pdf","page":19,"raw_title":"577.85 Simbiosis"}]'::jsonb,
            19,
            'Simbiosis mutualisme, simbiosis parasitisme masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '577.88'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '577.88',
            'Biologi Populasi',
            NULL,
            '577.88 Biologi Populasi',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '577.8' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Biologi"},{"type":"note","text":"Perkembangan Organisme dan Subjek yang Berkaitan"}]'::jsonb,
            '[{"file":"Kelas 570-579.pdf","page":19,"raw_title":"577.88 Biologi Populasi"}]'::jsonb,
            19,
            'Perkembangan Organisme dan Subjek yang Berkaitan'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '577.092'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '577.092',
            'Ahli Ecologi',
            NULL,
            '577.092 Ahli Ecologi',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '577.09' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Biologi"},{"type":"note","text":"Nomor opsional: 925.77 biografi ahli ekologi."},{"type":"note","text":"Proses Ekosistem Spesifik"}]'::jsonb,
            '[{"file":"Kelas 570-579.pdf","page":16,"raw_title":"577.092 Ahli Ecologi"}]'::jsonb,
            16,
            'Nomor opsional: 925.77 biografi ahli ekologi.
Proses Ekosistem Spesifik'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '577.789'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '577.789',
            'Ekologi Batu Karang',
            NULL,
            '577.789 Ekologi Batu Karang',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '577.78' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Biologi"}]'::jsonb,
            '[{"file":"Kelas 570-579.pdf","page":18,"raw_title":"577.789 Ekologi Batu Karang"}]'::jsonb,
            18,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '578.758'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '578.758',
            'Lingkungan Ekstrem',
            NULL,
            '578.758 Lingkungan Ekstrem',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '578.7' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Biologi"}]'::jsonb,
            '[{"file":"Kelas 570-579.pdf","page":20,"raw_title":"578.758 Lingkungan Ekstrem"}]'::jsonb,
            20,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '578.776'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '578.776',
            'Plankton',
            NULL,
            '578.776 Plankton',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '578.7' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Biologi"},{"type":"note","text":"Mikroorganisme"}]'::jsonb,
            '[{"file":"Kelas 570-579.pdf","page":20,"raw_title":"578.776 Plankton"}]'::jsonb,
            20,
            'Mikroorganisme'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    RAISE NOTICE 'DDC 570–579 (Biologi & Ilmu Hayat) Selesai: % baru dimasukkan, % dilewati.', v_inserted_count, v_skipped_count;
END $$;
