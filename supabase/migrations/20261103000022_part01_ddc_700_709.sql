-- ====================================================================
-- Maktabah Elektronik — DDC 700–709 (Kesenian Umum & Seni Rupa) (Bagian 01 dari 13)
-- Total Entri: 57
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
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '700.1'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '700.1',
            'Filsafat dan Teori Kesenian Umum, Filsafat dan Teori Karya Seni',
            NULL,
            '700.1 Filsafat dan Teori Kesenian Umum, Filsafat dan Teori Karya Seni',
            2,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '700' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kesenian"},{"type":"note","text":"Teknik kesenian, metodologi kesenian masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 700-709.pdf","page":1,"raw_title":"700.1 Filsafat dan Teori Kesenian Umum, Filsafat dan Teori Karya Seni"}]'::jsonb,
            1,
            'Teknik kesenian, metodologi kesenian masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '700.1 - 700.9'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '700.1 - 700.9',
            'Subdivisi Standar dari Kesenian',
            NULL,
            '700.1 - 700.9 Subdivisi Standar dari Kesenian',
            2,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '700' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'number_range',
            'verified',
            'pending',
            TRUE,
            FALSE,
            '[{"type":"group_header","text":"Kesenian"}]'::jsonb,
            '[{"file":"Kelas 700-709.pdf","page":1,"raw_title":"700.1 - 700.9 Subdivisi Standar dari Kesenian"}]'::jsonb,
            1,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '700.2'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '700.2',
            'Aneka Ragam tentang Kesenian Umum',
            NULL,
            '700.2 Aneka Ragam tentang Kesenian Umum',
            2,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '700' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kesenian"}]'::jsonb,
            '[{"file":"Kelas 700-709.pdf","page":1,"raw_title":"700.2 Aneka Ragam tentang Kesenian Umum"}]'::jsonb,
            1,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '700.3'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '700.3',
            'Kamus Kesenian Umum, Ensiklopedia Kesenian Umum, Konkordans Kesenian Umum',
            NULL,
            '700.3 Kamus Kesenian Umum, Ensiklopedia Kesenian Umum, Konkordans Kesenian Umum',
            2,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '700' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kesenian"},{"type":"note","text":"Kamus karya seni, ensiklopedia karya seni, konkordans karya seni masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 700-709.pdf","page":1,"raw_title":"700.3 Kamus Kesenian Umum, Ensiklopedia Kesenian Umum, Konkordans Kesenian Umum"}]'::jsonb,
            1,
            'Kamus karya seni, ensiklopedia karya seni, konkordans karya seni masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '700.4'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '700.4',
            'Topik-topik Khusus tentang Kesenian Umum',
            NULL,
            '700.4 Topik-topik Khusus tentang Kesenian Umum',
            2,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '700' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kesenian"}]'::jsonb,
            '[{"file":"Kelas 700-709.pdf","page":1,"raw_title":"700.4 Topik-topik Khusus tentang Kesenian Umum"}]'::jsonb,
            1,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '700.5'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '700.5',
            'Terbitan Berseri Kesenian Umum, Terbitan Berkala Kesenian Umum',
            NULL,
            '700.5 Terbitan Berseri Kesenian Umum, Terbitan Berkala Kesenian Umum',
            2,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '700' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kesenian"},{"type":"note","text":"Majalah kesenian, jurnal kesenian, buletin kesenian masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 700-709.pdf","page":2,"raw_title":"700.5 Terbitan Berseri Kesenian Umum, Terbitan Berkala Kesenian Umum"}]'::jsonb,
            2,
            'Majalah kesenian, jurnal kesenian, buletin kesenian masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '700.6'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '700.6',
            'Organisasi dan Manajemen Kesenian Umum',
            NULL,
            '700.6 Organisasi dan Manajemen Kesenian Umum',
            2,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '700' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kesenian"}]'::jsonb,
            '[{"file":"Kelas 700-709.pdf","page":2,"raw_title":"700.6 Organisasi dan Manajemen Kesenian Umum"}]'::jsonb,
            2,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '700.7'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '700.7',
            'Pendidikan Kesenian Umum, Pelatihan Kesenian Umum',
            NULL,
            '700.7 Pendidikan Kesenian Umum, Pelatihan Kesenian Umum',
            2,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '700' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kesenian"}]'::jsonb,
            '[{"file":"Kelas 700-709.pdf","page":2,"raw_title":"700.7 Pendidikan Kesenian Umum, Pelatihan Kesenian Umum"}]'::jsonb,
            2,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '700.9'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '700.9',
            'Sejarah Kesenian Umum, Lokasi Geografis Tertentu Kesenian Umum',
            NULL,
            '700.9 Sejarah Kesenian Umum, Lokasi Geografis Tertentu Kesenian Umum',
            2,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '700' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kesenian"},{"type":"note","text":"Tambahkan notasi dari Tabel 2 atau Tabel 2 Perluasan Wilayah Indonesia apabila diperlukan."},{"type":"example","text":"Contoh: kesenian umum di Indonesia 700.9598, sejarah kesenian umum di Indonesia 700.9598."}]'::jsonb,
            '[{"file":"Kelas 700-709.pdf","page":2,"raw_title":"700.9 Sejarah Kesenian Umum, Lokasi Geografis Tertentu Kesenian Umum"}]'::jsonb,
            2,
            'Tambahkan notasi dari Tabel 2 atau Tabel 2 Perluasan Wilayah Indonesia apabila diperlukan.
Contoh: kesenian umum di Indonesia 700.9598, sejarah kesenian umum di Indonesia 700.9598.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '700.42 - 700.49'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '700.42 - 700.49',
            'Kesenian dengan Tema dan Subjek Khusus',
            NULL,
            '700.42 - 700.49 Kesenian dengan Tema dan Subjek Khusus',
            2,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '700' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'number_range',
            'verified',
            'pending',
            TRUE,
            FALSE,
            '[{"type":"group_header","text":"Kesenian"},{"type":"note","text":"Tambahkan pada nomor dasar 700.4 dengan mengikuti angka 3 notasi 32 - 39 dari Tabel 3C."},{"type":"example","text":"Contoh: tema sejarah dalam seni 700.458 (bukan 700.4358)."}]'::jsonb,
            '[{"file":"Kelas 700-709.pdf","page":2,"raw_title":"700.42 - 700.49 Kesenian dengan Tema dan Subjek Khusus"}]'::jsonb,
            2,
            'Tambahkan pada nomor dasar 700.4 dengan mengikuti angka 3 notasi 32 - 39 dari Tabel 3C.
Contoh: tema sejarah dalam seni 700.458 (bukan 700.4358).'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '701'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '701',
            'Filsafat dan Teori Seni Rupa dan Seni Dekoratif',
            NULL,
            '701 Filsafat dan Teori Seni Rupa dan Seni Dekoratif',
            2,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '700' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kesenian"},{"type":"exclusion_note","text":"Jangan digunakan untuk seni grafika dan seni dekoratif; kelaskan di 740."},{"type":"exclusion_note","text":"Jangan digunakan untuk seni dekoratif saja; kelaskan di 745."}]'::jsonb,
            '[{"file":"Kelas 700-709.pdf","page":2,"raw_title":"701 Filsafat dan Teori Seni Rupa dan Seni Dekoratif"}]'::jsonb,
            2,
            'Jangan digunakan untuk seni grafika dan seni dekoratif; kelaskan di 740.
Jangan digunakan untuk seni dekoratif saja; kelaskan di 745.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '701 - 708'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '701 - 708',
            'Subdivisi Standar dari Seni Rupa dan Seni Dekoratif',
            NULL,
            '701 - 708 Subdivisi Standar dari Seni Rupa dan Seni Dekoratif',
            2,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '700' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'number_range',
            'verified',
            'pending',
            TRUE,
            FALSE,
            '[{"type":"group_header","text":"Kesenian"}]'::jsonb,
            '[{"file":"Kelas 700-709.pdf","page":2,"raw_title":"701 - 708 Subdivisi Standar dari Seni Rupa dan Seni Dekoratif"}]'::jsonb,
            2,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '702'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '702',
            'Aneka Ragam tentang Seni Rupa dan Seni Dekoratif',
            NULL,
            '702 Aneka Ragam tentang Seni Rupa dan Seni Dekoratif',
            2,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '700' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kesenian"},{"type":"note","text":"Alat-alat, prosedur, perlengkapan, benda yang berhubungan dengan seni dekoratif masuk ke kelas ini."},{"type":"note","text":"Begitu juga montage, assemblage, produksi kesenian."}]'::jsonb,
            '[{"file":"Kelas 700-709.pdf","page":3,"raw_title":"702 Aneka Ragam tentang Seni Rupa dan Seni Dekoratif"}]'::jsonb,
            3,
            'Alat-alat, prosedur, perlengkapan, benda yang berhubungan dengan seni dekoratif masuk ke kelas ini.
Begitu juga montage, assemblage, produksi kesenian.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '703'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '703',
            'Kamus Seni Rupa dan Seni Dekoratif, Ensiklopedia Seni Rupa dan Seni Dekoratif, Konkordans Seni Rupa dan Seni',
            NULL,
            '703 Kamus Seni Rupa dan Seni Dekoratif, Ensiklopedia Seni Rupa dan Seni Dekoratif, Konkordans Seni Rupa dan Seni',
            2,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '700' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kesenian"},{"type":"note","text":"Dekoratif"}]'::jsonb,
            '[{"file":"Kelas 700-709.pdf","page":3,"raw_title":"703 Kamus Seni Rupa dan Seni Dekoratif, Ensiklopedia Seni Rupa dan Seni Dekoratif, Konkordans Seni Rupa dan Seni"}]'::jsonb,
            3,
            'Dekoratif'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '704.9'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '704.9',
            'Ikonografi, Ikon, Gambar',
            NULL,
            '704.9 Ikonografi, Ikon, Gambar',
            2,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '700' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kesenian"},{"type":"note","text":"Ikonografi: seni mewujudkan imajinasi/pikiran seseorang pada suatu benda dengan menggunakan gambar, patung, karakter, dan lain-"},{"type":"note","text":"lain."}]'::jsonb,
            '[{"file":"Kelas 700-709.pdf","page":3,"raw_title":"704.9 Ikonografi, Ikon, Gambar"}]'::jsonb,
            3,
            'Ikonografi: seni mewujudkan imajinasi/pikiran seseorang pada suatu benda dengan menggunakan gambar, patung, karakter, dan lain-
lain.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '705'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '705',
            'Terbitan Berseri Seni Rupa dan Seni Dekoratif, Terbitan Berkala Seni Rupa dan Seni Dekoratif',
            NULL,
            '705 Terbitan Berseri Seni Rupa dan Seni Dekoratif, Terbitan Berkala Seni Rupa dan Seni Dekoratif',
            2,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '700' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kesenian"},{"type":"note","text":"Majalah seni rupa dan seni dekoratif, jurnal seni rupa dan seni dekoratif, buletin seni rupa dan seni dekoratif masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 700-709.pdf","page":4,"raw_title":"705 Terbitan Berseri Seni Rupa dan Seni Dekoratif, Terbitan Berkala Seni Rupa dan Seni Dekoratif"}]'::jsonb,
            4,
            'Majalah seni rupa dan seni dekoratif, jurnal seni rupa dan seni dekoratif, buletin seni rupa dan seni dekoratif masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '707'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '707',
            'Pendidikan Seni Rupa dan Seni Dekoratif, Pelatihan Seni Rupa dan Seni Dekoratif',
            NULL,
            '707 Pendidikan Seni Rupa dan Seni Dekoratif, Pelatihan Seni Rupa dan Seni Dekoratif',
            2,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '700' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kesenian"}]'::jsonb,
            '[{"file":"Kelas 700-709.pdf","page":4,"raw_title":"707 Pendidikan Seni Rupa dan Seni Dekoratif, Pelatihan Seni Rupa dan Seni Dekoratif"}]'::jsonb,
            4,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '708'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '708',
            'Galeri, Gedung Kesenian dan Museum Kesenian',
            NULL,
            '708 Galeri, Gedung Kesenian dan Museum Kesenian',
            2,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '700' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kesenian"},{"type":"note","text":"Galeri benda-benda seni, pameran benda-benda seni masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 700-709.pdf","page":4,"raw_title":"708 Galeri, Gedung Kesenian dan Museum Kesenian"}]'::jsonb,
            4,
            'Galeri benda-benda seni, pameran benda-benda seni masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '709'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '709',
            'Sejarah Seni Rupa dan Seni Dekoratif, Periodesasi Seni Rupa dan Seni Dekoratif',
            NULL,
            '709 Sejarah Seni Rupa dan Seni Dekoratif, Periodesasi Seni Rupa dan Seni Dekoratif',
            2,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '700' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kesenian"}]'::jsonb,
            '[{"file":"Kelas 700-709.pdf","page":5,"raw_title":"709 Sejarah Seni Rupa dan Seni Dekoratif, Periodesasi Seni Rupa dan Seni Dekoratif"}]'::jsonb,
            5,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '700.25'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '700.25',
            'Direktori Kesenian Umum',
            NULL,
            '700.25 Direktori Kesenian Umum',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '700.2' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kesenian"}]'::jsonb,
            '[{"file":"Kelas 700-709.pdf","page":1,"raw_title":"700.25 Direktori Kesenian Umum"}]'::jsonb,
            1,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '700.41'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '700.41',
            'Kesenian yang Menampilkan Gaya, Suasana, dan Aliran',
            NULL,
            '700.41 Kesenian yang Menampilkan Gaya, Suasana, dan Aliran',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '700.4' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kesenian"},{"type":"note","text":"Tambahkan pada nomor 700.41 dengan mengikuti angka 1 notasi 11 - 18 dari Tabel 3C."},{"type":"example","text":"Contoh: horor dalam seni 700.4164 (bukan 700.41164)."}]'::jsonb,
            '[{"file":"Kelas 700-709.pdf","page":1,"raw_title":"700.41 Kesenian yang Menampilkan Gaya, Suasana, dan Aliran"}]'::jsonb,
            1,
            'Tambahkan pada nomor 700.41 dengan mengikuti angka 1 notasi 11 - 18 dari Tabel 3C.
Contoh: horor dalam seni 700.4164 (bukan 700.41164).'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '700.72'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '700.72',
            'Riset Penelitian Kesenian Umum',
            NULL,
            '700.72 Riset Penelitian Kesenian Umum',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '700.7' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kesenian"},{"type":"note","text":"Eksperimen kesenian masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 700-709.pdf","page":2,"raw_title":"700.72 Riset Penelitian Kesenian Umum"}]'::jsonb,
            2,
            'Eksperimen kesenian masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '700.92'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '700.92',
            'Seniman, Ahli Kesenian',
            NULL,
            '700.92 Seniman, Ahli Kesenian',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '700.9' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kesenian"},{"type":"note","text":"Nomor opsional: 927 biografi seniman, biografi ahli kesenian."},{"type":"note","text":"Seni Rupa dan Seni Dekoratif"}]'::jsonb,
            '[{"file":"Kelas 700-709.pdf","page":2,"raw_title":"700.92 Seniman, Ahli Kesenian"}]'::jsonb,
            2,
            'Nomor opsional: 927 biografi seniman, biografi ahli kesenian.
Seni Rupa dan Seni Dekoratif'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '701.9'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '701.9',
            'Metodologi Seni, Metodologi Kesenian',
            NULL,
            '701.9 Metodologi Seni, Metodologi Kesenian',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '701' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kesenian"}]'::jsonb,
            '[{"file":"Kelas 700-709.pdf","page":3,"raw_title":"701.9 Metodologi Seni, Metodologi Kesenian"}]'::jsonb,
            3,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '701.15'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '701.15',
            'Aspek Kreatif Seni',
            NULL,
            '701.15 Aspek Kreatif Seni',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '701' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kesenian"},{"type":"note","text":"Kreatif imajinasi masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 700-709.pdf","page":3,"raw_title":"701.15 Aspek Kreatif Seni"}]'::jsonb,
            3,
            'Kreatif imajinasi masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '701.18'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '701.18',
            'Kritik Seni dan Apresiasi Seni',
            NULL,
            '701.18 Kritik Seni dan Apresiasi Seni',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '701' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kesenian"},{"type":"note","text":"Kritik dan apresiasi kesenian masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 700-709.pdf","page":3,"raw_title":"701.18 Kritik Seni dan Apresiasi Seni"}]'::jsonb,
            3,
            'Kritik dan apresiasi kesenian masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '702.874'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '702.874',
            'Pemalsuan Karya Seni',
            NULL,
            '702.874 Pemalsuan Karya Seni',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '702' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kesenian"},{"type":"note","text":"Karya komprehensif tentang pemalsuan karya seni masuk ke kelas ini."},{"type":"exclusion_note","text":"Jangan digunakan untuk pemalsuan lukisan; kelaskan di 751.58."},{"type":"exclusion_note","text":"Jangan digunakan untuk pemalsuan seni percatakan; kelaskan di 769.174."}]'::jsonb,
            '[{"file":"Kelas 700-709.pdf","page":3,"raw_title":"702.874 Pemalsuan Karya Seni"}]'::jsonb,
            3,
            'Karya komprehensif tentang pemalsuan karya seni masuk ke kelas ini.
Jangan digunakan untuk pemalsuan lukisan; kelaskan di 751.58.
Jangan digunakan untuk pemalsuan seni percatakan; kelaskan di 769.174.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '704.942'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '704.942',
            'Figur Manusia',
            NULL,
            '704.942 Figur Manusia',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '704.9' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kesenian"},{"type":"note","text":"Seni potret, seni erotis, seni pornografi masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 700-709.pdf","page":3,"raw_title":"704.942 Figur Manusia"}]'::jsonb,
            3,
            'Seni potret, seni erotis, seni pornografi masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '704.943'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '704.943',
            'Alam dan Benda Mati',
            NULL,
            '704.943 Alam dan Benda Mati',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '704.9' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kesenian"},{"type":"note","text":"Seni dengan bentuk dasar lanskap masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 700-709.pdf","page":4,"raw_title":"704.943 Alam dan Benda Mati"}]'::jsonb,
            4,
            'Seni dengan bentuk dasar lanskap masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '704.946'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '704.946',
            'Simbolisme dan Kiasan',
            NULL,
            '704.946 Simbolisme dan Kiasan',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '704.9' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kesenian"},{"type":"note","text":"Seni tentang simbol, simbologi masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 700-709.pdf","page":4,"raw_title":"704.946 Simbolisme dan Kiasan"}]'::jsonb,
            4,
            'Seni tentang simbol, simbologi masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '704.947'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '704.947',
            'Mitologi dan Legenda',
            NULL,
            '704.947 Mitologi dan Legenda',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '704.9' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kesenian"},{"type":"note","text":"Seni yang berhubungan dengan mitologi masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 700-709.pdf","page":4,"raw_title":"704.947 Mitologi dan Legenda"}]'::jsonb,
            4,
            'Seni yang berhubungan dengan mitologi masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '704.9482'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '704.9482',
            'Ikonografi Kristen',
            NULL,
            '704.9482 Ikonografi Kristen',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '704.9' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kesenian"},{"type":"example","text":"Contoh: santo, santa clauss, sinterklas dan lain-lain."}]'::jsonb,
            '[{"file":"Kelas 700-709.pdf","page":4,"raw_title":"704.9482 Ikonografi Kristen"}]'::jsonb,
            4,
            'Contoh: santo, santa clauss, sinterklas dan lain-lain.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '704.9489'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '704.9489',
            'Ikonografi Agama-agama Lain',
            NULL,
            '704.9489 Ikonografi Agama-agama Lain',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '704.9' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kesenian"}]'::jsonb,
            '[{"file":"Kelas 700-709.pdf","page":4,"raw_title":"704.9489 Ikonografi Agama-agama Lain"}]'::jsonb,
            4,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '707.2'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '707.2',
            'Riset Penelitian Seni Rupa dan Seni Dekoratif',
            NULL,
            '707.2 Riset Penelitian Seni Rupa dan Seni Dekoratif',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '707' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kesenian"},{"type":"note","text":"Eksperimen seni rupa dan seni dekoratif masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 700-709.pdf","page":4,"raw_title":"707.2 Riset Penelitian Seni Rupa dan Seni Dekoratif"}]'::jsonb,
            4,
            'Eksperimen seni rupa dan seni dekoratif masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '708.1'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '708.1',
            'Galeri Kesenian di Amerika Utara',
            NULL,
            '708.1 Galeri Kesenian di Amerika Utara',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '708' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kesenian"},{"type":"note","text":"Galeri kesenian di Amerika Serikat dan Kanada masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 700-709.pdf","page":4,"raw_title":"708.1 Galeri Kesenian di Amerika Utara"}]'::jsonb,
            4,
            'Galeri kesenian di Amerika Serikat dan Kanada masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '708.2'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '708.2',
            'Galeri Kesenian di Britania Raya',
            NULL,
            '708.2 Galeri Kesenian di Britania Raya',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '708' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kesenian"},{"type":"note","text":"Galeri kesenian di Inggris, Skotlandia, Irlandia, dan Wales masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 700-709.pdf","page":5,"raw_title":"708.2 Galeri Kesenian di Britania Raya"}]'::jsonb,
            5,
            'Galeri kesenian di Inggris, Skotlandia, Irlandia, dan Wales masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '708.3 - 708.8'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '708.3 - 708.8',
            'Galeri Kesenian di Eropa',
            NULL,
            '708.3 - 708.8 Galeri Kesenian di Eropa',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '708' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'number_range',
            'verified',
            'pending',
            TRUE,
            FALSE,
            '[{"type":"group_header","text":"Kesenian"},{"type":"note","text":"Tambahkan pada nomor dasar 708 dengan mengikuti angka 4 notasi 43 - 48 dari Tabel 2 ."},{"type":"example","text":"Contoh: galeri kesenian di Prancis 708.4 (bukan 708.44)."}]'::jsonb,
            '[{"file":"Kelas 700-709.pdf","page":5,"raw_title":"708.3 - 708.8 Galeri Kesenian di Eropa"}]'::jsonb,
            5,
            'Tambahkan pada nomor dasar 708 dengan mengikuti angka 4 notasi 43 - 48 dari Tabel 2 .
Contoh: galeri kesenian di Prancis 708.4 (bukan 708.44).'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '708.9'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '708.9',
            'Galeri Kesenian di Lokasi Lain',
            NULL,
            '708.9 Galeri Kesenian di Lokasi Lain',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '708' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kesenian"},{"type":"note","text":"Tambahkan nomor dasar 708.9 notasi 1 - 9 dari Tabel 2 ."},{"type":"example","text":"Contoh: galeri kesenian di Jepang 708.952."}]'::jsonb,
            '[{"file":"Kelas 700-709.pdf","page":5,"raw_title":"708.9 Galeri Kesenian di Lokasi Lain"}]'::jsonb,
            5,
            'Tambahkan nomor dasar 708.9 notasi 1 - 9 dari Tabel 2 .
Contoh: galeri kesenian di Jepang 708.952.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '709.01'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '709.01',
            'Periode Seni Rupa dan Seni Dekoratif pada Masa-masa Awal sampai dengan Tahun 499',
            NULL,
            '709.01 Periode Seni Rupa dan Seni Dekoratif pada Masa-masa Awal sampai dengan Tahun 499',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '709' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kesenian"},{"type":"note","text":"Periode seni zaman paleolithic, periode seni zaman batu sampai dengan awal tahun masehi masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 700-709.pdf","page":5,"raw_title":"709.01 Periode Seni Rupa dan Seni Dekoratif pada Masa-masa Awal sampai dengan Tahun 499"}]'::jsonb,
            5,
            'Periode seni zaman paleolithic, periode seni zaman batu sampai dengan awal tahun masehi masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '709.02'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '709.02',
            'Periode Seni Rupa dan Seni Dekoratif pada Tahun 500 sampai dengan Tahun 1499, Periode Kesenian pada Abad',
            NULL,
            '709.02 Periode Seni Rupa dan Seni Dekoratif pada Tahun 500 sampai dengan Tahun 1499, Periode Kesenian pada Abad',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '709' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kesenian"},{"type":"note","text":"Pertengahan"}]'::jsonb,
            '[{"file":"Kelas 700-709.pdf","page":5,"raw_title":"709.02 Periode Seni Rupa dan Seni Dekoratif pada Tahun 500 sampai dengan Tahun 1499, Periode Kesenian pada Abad"}]'::jsonb,
            5,
            'Pertengahan'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '709.03'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '709.03',
            'Periode Seni Rupa dan Seni Dekoratif Modern, Tahun 1500 sampai dengan Tahun 1899',
            NULL,
            '709.03 Periode Seni Rupa dan Seni Dekoratif Modern, Tahun 1500 sampai dengan Tahun 1899',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '709' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kesenian"},{"type":"exclusion_note","text":"Jangan digunakan untuk kesenian modern; kelaskan di 709.04."}]'::jsonb,
            '[{"file":"Kelas 700-709.pdf","page":6,"raw_title":"709.03 Periode Seni Rupa dan Seni Dekoratif Modern, Tahun 1500 sampai dengan Tahun 1899"}]'::jsonb,
            6,
            'Jangan digunakan untuk kesenian modern; kelaskan di 709.04.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '709.3 - 709.9'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '709.3 - 709.9',
            'Periode Seni Rupa dan Seni Dekoratif di Lokasi Tertentu',
            NULL,
            '709.3 - 709.9 Periode Seni Rupa dan Seni Dekoratif di Lokasi Tertentu',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '709' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'number_range',
            'verified',
            'pending',
            TRUE,
            FALSE,
            '[{"type":"group_header","text":"Kesenian"},{"type":"note","text":"Tambahkan pada nomor dasar 709 notasi 3 - 9 dari Tabel 2 ."},{"type":"example","text":"Contoh: periode seni rupa dan seni dekoratif di Jerman 709.43."},{"type":"note","text":"Apabila menggunakan periodesasi tahun tambahkan notasi mulai -09 dari Tabel 1 ."},{"type":"example","text":"Contoh: periode seni rupa dan seni dekoratif abad 20 di Jerman 709.430904."}]'::jsonb,
            '[{"file":"Kelas 700-709.pdf","page":7,"raw_title":"709.3 - 709.9 Periode Seni Rupa dan Seni Dekoratif di Lokasi Tertentu"}]'::jsonb,
            7,
            'Tambahkan pada nomor dasar 709 notasi 3 - 9 dari Tabel 2 .
Contoh: periode seni rupa dan seni dekoratif di Jerman 709.43.
Apabila menggunakan periodesasi tahun tambahkan notasi mulai -09 dari Tabel 1 .
Contoh: periode seni rupa dan seni dekoratif abad 20 di Jerman 709.430904.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '709.04'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '709.04',
            'Periode Seni Rupa dan Seni Dekoratif Abad 20, Tahun 1900 sampai dengan Tahun 1999, Seni Rupa dan Seni Dekoratif',
            NULL,
            '709.04 Periode Seni Rupa dan Seni Dekoratif Abad 20, Tahun 1900 sampai dengan Tahun 1999, Seni Rupa dan Seni Dekoratif',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '709' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kesenian"},{"type":"note","text":"Modern"},{"type":"note","text":"Fungsionalisme, kubisme, futurisme, ekspressionisme, fauvisme, abstraksionisme, nonobjektivitas, konstruktifisme, minimalisme,"},{"type":"note","text":"dadaisme, surrealisme, pop art, op art, seni konseptual, strukturalisme, art brut masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 700-709.pdf","page":7,"raw_title":"709.04 Periode Seni Rupa dan Seni Dekoratif Abad 20, Tahun 1900 sampai dengan Tahun 1999, Seni Rupa dan Seni Dekoratif"}]'::jsonb,
            7,
            'Modern
Fungsionalisme, kubisme, futurisme, ekspressionisme, fauvisme, abstraksionisme, nonobjektivitas, konstruktifisme, minimalisme,
dadaisme, surrealisme, pop art, op art, seni konseptual, strukturalisme, art brut masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '709.05'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '709.05',
            'Periode Seni Rupa dan Seni Dekoratif Abad 21, Tahun 2000 sampai dengan Tahun 2099',
            NULL,
            '709.05 Periode Seni Rupa dan Seni Dekoratif Abad 21, Tahun 2000 sampai dengan Tahun 2099',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '709' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kesenian"}]'::jsonb,
            '[{"file":"Kelas 700-709.pdf","page":7,"raw_title":"709.05 Periode Seni Rupa dan Seni Dekoratif Abad 21, Tahun 2000 sampai dengan Tahun 2099"}]'::jsonb,
            7,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '709.598'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '709.598',
            'Periode Seni Rupa dan Seni Dekoratif di Indonesia',
            NULL,
            '709.598 Periode Seni Rupa dan Seni Dekoratif di Indonesia',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '709' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kesenian"},{"type":"note","text":"Periodesasi seni rupa dan seni dekoratif di Indonesia mulai zaman prasejarah, zaman penjajahan sampai era modern masuk ke kelas"},{"type":"note","text":"ini."},{"type":"note","text":"Apabila menggunakan periodesasi tahun tambahkan notasi mulai -09 dari Tabel 1 ."},{"type":"example","text":"Contoh: periode seni rupa dan seni dekoratif abad 20 di Indonesia 709.5980904."},{"type":"note","text":"Tambahkan pada nomor dasar 709 notasi dari Tabel 2 Perluasan Wilayah Indonesia untuk lokasi yang lebih rinci."},{"type":"example","text":"Contoh: periodesasi seni rupa dan seni dekoratif abad 20 di Denpasar 709.59862210904."}]'::jsonb,
            '[{"file":"Kelas 700-709.pdf","page":7,"raw_title":"709.598 Periode Seni Rupa dan Seni Dekoratif di Indonesia"}]'::jsonb,
            7,
            'Periodesasi seni rupa dan seni dekoratif di Indonesia mulai zaman prasejarah, zaman penjajahan sampai era modern masuk ke kelas
ini.
Apabila menggunakan periodesasi tahun tambahkan notasi mulai -09 dari Tabel 1 .
Contoh: periode seni rupa dan seni dekoratif abad 20 di Indonesia 709.5980904.
Tambahkan pada nomor dasar 709 notasi dari Tabel 2 Perluasan Wilayah Indonesia untuk lokasi yang lebih rinci.
Contoh: periodesasi seni rupa dan seni dekoratif abad 20 di Denpasar 709.59862210904.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '708.9598'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '708.9598',
            'Galeri Kesenian di Indonesia',
            NULL,
            '708.9598 Galeri Kesenian di Indonesia',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '708.9' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kesenian"},{"type":"note","text":"Tambahkan pada nomor dasar 708.9 notasi dari Tabel 2 Perluasan Wilayah Indonesia untuk lokasi yang lebih rinci."},{"type":"example","text":"Contoh: galeri kesenian di Tabanan 708.95986222."},{"type":"note","text":"Sejarah Seni Rupa dan Seni Dekoratif"}]'::jsonb,
            '[{"file":"Kelas 700-709.pdf","page":5,"raw_title":"708.9598 Galeri Kesenian di Indonesia"}]'::jsonb,
            5,
            'Tambahkan pada nomor dasar 708.9 notasi dari Tabel 2 Perluasan Wilayah Indonesia untuk lokasi yang lebih rinci.
Contoh: galeri kesenian di Tabanan 708.95986222.
Sejarah Seni Rupa dan Seni Dekoratif'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '709.022'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '709.022',
            'Periode Seni Rupa dan Seni Dekoratif pada Abad ke-13, Periode Kesenian pada Masa Gothic',
            NULL,
            '709.022 Periode Seni Rupa dan Seni Dekoratif pada Abad ke-13, Periode Kesenian pada Masa Gothic',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '709.02' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kesenian"}]'::jsonb,
            '[{"file":"Kelas 700-709.pdf","page":6,"raw_title":"709.022 Periode Seni Rupa dan Seni Dekoratif pada Abad ke-13, Periode Kesenian pada Masa Gothic"}]'::jsonb,
            6,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '709.023'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '709.023',
            'PeriodeSeni Rupa dan Seni Dekoratif pada Abad ke-14',
            NULL,
            '709.023 PeriodeSeni Rupa dan Seni Dekoratif pada Abad ke-14',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '709.02' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kesenian"}]'::jsonb,
            '[{"file":"Kelas 700-709.pdf","page":6,"raw_title":"709.023 PeriodeSeni Rupa dan Seni Dekoratif pada Abad ke-14"}]'::jsonb,
            6,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '709.024'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '709.024',
            'Periode Seni Rupa dan Seni Dekoratif pada Abad ke-13, Periode Kesenian pada Masa Renaissance',
            NULL,
            '709.024 Periode Seni Rupa dan Seni Dekoratif pada Abad ke-13, Periode Kesenian pada Masa Renaissance',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '709.02' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kesenian"}]'::jsonb,
            '[{"file":"Kelas 700-709.pdf","page":6,"raw_title":"709.024 Periode Seni Rupa dan Seni Dekoratif pada Abad ke-13, Periode Kesenian pada Masa Renaissance"}]'::jsonb,
            6,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '709.031'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '709.031',
            'Periode Seni Rupa dan Seni Dekoratif pada Abad ke-16',
            NULL,
            '709.031 Periode Seni Rupa dan Seni Dekoratif pada Abad ke-16',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '709.03' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kesenian"}]'::jsonb,
            '[{"file":"Kelas 700-709.pdf","page":6,"raw_title":"709.031 Periode Seni Rupa dan Seni Dekoratif pada Abad ke-16"}]'::jsonb,
            6,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '709.032'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '709.032',
            'Periode Seni Rupa dan Seni Dekoratif pada Abad ke-17, Periode Kesenian pada Masa Barok',
            NULL,
            '709.032 Periode Seni Rupa dan Seni Dekoratif pada Abad ke-17, Periode Kesenian pada Masa Barok',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '709.03' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kesenian"}]'::jsonb,
            '[{"file":"Kelas 700-709.pdf","page":6,"raw_title":"709.032 Periode Seni Rupa dan Seni Dekoratif pada Abad ke-17, Periode Kesenian pada Masa Barok"}]'::jsonb,
            6,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '709.033'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '709.033',
            'Periode Seni Rupa dan Seni Dekoratif pada Abad ke-18',
            NULL,
            '709.033 Periode Seni Rupa dan Seni Dekoratif pada Abad ke-18',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '709.03' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kesenian"}]'::jsonb,
            '[{"file":"Kelas 700-709.pdf","page":6,"raw_title":"709.033 Periode Seni Rupa dan Seni Dekoratif pada Abad ke-18"}]'::jsonb,
            6,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '709.034'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '709.034',
            'Periode Seni Rupa dan Seni Dekoratif pada Abad ke-19',
            NULL,
            '709.034 Periode Seni Rupa dan Seni Dekoratif pada Abad ke-19',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '709.03' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kesenian"},{"type":"note","text":"Periode seni neoklasikisme, romantisme, naturalisme, realisme, impresionisme, neo-impresionisme, postimpresionisme, simbolisme,"},{"type":"note","text":"sintestisme, kitsch, art nouveau masuk ke kelas ini."},{"type":"note","text":"Begitu juga luminisme, pleinairisme, divisionisme, pointilisme."}]'::jsonb,
            '[{"file":"Kelas 700-709.pdf","page":6,"raw_title":"709.034 Periode Seni Rupa dan Seni Dekoratif pada Abad ke-19"}]'::jsonb,
            6,
            'Periode seni neoklasikisme, romantisme, naturalisme, realisme, impresionisme, neo-impresionisme, postimpresionisme, simbolisme,
sintestisme, kitsch, art nouveau masuk ke kelas ini.
Begitu juga luminisme, pleinairisme, divisionisme, pointilisme.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '709.0212'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '709.0212',
            'Periode Seni Rupa dan Seni Dekoratif pada Masa Awal Kekeristenan',
            NULL,
            '709.0212 Periode Seni Rupa dan Seni Dekoratif pada Masa Awal Kekeristenan',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '709.02' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kesenian"}]'::jsonb,
            '[{"file":"Kelas 700-709.pdf","page":5,"raw_title":"709.0212 Periode Seni Rupa dan Seni Dekoratif pada Masa Awal Kekeristenan"}]'::jsonb,
            5,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '709.0214'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '709.0214',
            'Periode Seni Rupa dan Seni Dekoratif pada Masa Bizantium',
            NULL,
            '709.0214 Periode Seni Rupa dan Seni Dekoratif pada Masa Bizantium',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '709.02' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kesenian"}]'::jsonb,
            '[{"file":"Kelas 700-709.pdf","page":6,"raw_title":"709.0214 Periode Seni Rupa dan Seni Dekoratif pada Masa Bizantium"}]'::jsonb,
            6,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '709.0216'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '709.0216',
            'Periode Seni Rupa dan Seni Dekoratif pada Masa Romanesque',
            NULL,
            '709.0216 Periode Seni Rupa dan Seni Dekoratif pada Masa Romanesque',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '709.02' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kesenian"}]'::jsonb,
            '[{"file":"Kelas 700-709.pdf","page":6,"raw_title":"709.0216 Periode Seni Rupa dan Seni Dekoratif pada Masa Romanesque"}]'::jsonb,
            6,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '709.0332'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '709.0332',
            'Periode Seni Rupa dan Seni Dekoratif pada Masa Rokoko',
            NULL,
            '709.0332 Periode Seni Rupa dan Seni Dekoratif pada Masa Rokoko',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '709.033' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kesenian"}]'::jsonb,
            '[{"file":"Kelas 700-709.pdf","page":6,"raw_title":"709.0332 Periode Seni Rupa dan Seni Dekoratif pada Masa Rokoko"}]'::jsonb,
            6,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    RAISE NOTICE 'DDC 700–709 (Kesenian Umum & Seni Rupa) Selesai: % baru dimasukkan, % dilewati.', v_inserted_count, v_skipped_count;
END $$;
