-- ====================================================================
-- Maktabah Elektronik — DDC 770–779 (Fotografi, Seni Komputer & Sinematografi) (Bagian 08 dari 13)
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
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '770'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '770',
            'Fotografi, Seni Komputer, Sinematografi, Videografi',
            NULL,
            '770 Fotografi, Seni Komputer, Sinematografi, Videografi',
            2,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '700' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Fotografi, Seni Komputer, Sinematografi, Videografi"},{"type":"note","text":"Fotografi konvensional, fotografi digital masuk ke kelas ini."},{"type":"note","text":"Begitu juga seni foto."},{"type":"exclusion_note","text":"Jangan digunakan untuk seni komputer saja; kelaskan di 776."},{"type":"exclusion_note","text":"Jangan digunakan untuk sinematografi dan videografi; kelaskan di 777."}]'::jsonb,
            '[{"file":"Kelas 770-779.pdf","page":1,"raw_title":"770 Fotografi, Seni Komputer, Sinematografi, Videografi"}]'::jsonb,
            1,
            'Fotografi konvensional, fotografi digital masuk ke kelas ini.
Begitu juga seni foto.
Jangan digunakan untuk seni komputer saja; kelaskan di 776.
Jangan digunakan untuk sinematografi dan videografi; kelaskan di 777.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '770.1'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '770.1',
            'Filsafat dan Teori Fotografi, Filsafat dan Teori Seni Komputer',
            NULL,
            '770.1 Filsafat dan Teori Fotografi, Filsafat dan Teori Seni Komputer',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '770' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Fotografi, Seni Komputer, Sinematografi, Videografi"}]'::jsonb,
            '[{"file":"Kelas 770-779.pdf","page":1,"raw_title":"770.1 Filsafat dan Teori Fotografi, Filsafat dan Teori Seni Komputer"}]'::jsonb,
            1,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '770.1 - 770.9'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '770.1 - 770.9',
            'Subdivisi Standar dari Fotografi, Seni Komputer',
            NULL,
            '770.1 - 770.9 Subdivisi Standar dari Fotografi, Seni Komputer',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '770' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'number_range',
            'verified',
            'pending',
            TRUE,
            FALSE,
            '[{"type":"group_header","text":"Fotografi, Seni Komputer, Sinematografi, Videografi"}]'::jsonb,
            '[{"file":"Kelas 770-779.pdf","page":1,"raw_title":"770.1 - 770.9 Subdivisi Standar dari Fotografi, Seni Komputer"}]'::jsonb,
            1,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '770.2'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '770.2',
            'Aneka Ragam tentang Fotografi, Aneka Ragam tentang Seni Komputer',
            NULL,
            '770.2 Aneka Ragam tentang Fotografi, Aneka Ragam tentang Seni Komputer',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '770' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Fotografi, Seni Komputer, Sinematografi, Videografi"},{"type":"note","text":"Fotografi sebagai profesi, fotografi sebagai hobi masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 770-779.pdf","page":1,"raw_title":"770.2 Aneka Ragam tentang Fotografi, Aneka Ragam tentang Seni Komputer"}]'::jsonb,
            1,
            'Fotografi sebagai profesi, fotografi sebagai hobi masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '770.3'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '770.3',
            'Kamus Fotografi, Ensiklopedia Fotografi, Konkordans Fotografi, Kamus Seni Komputer, Ensiklopedia Seni Komputer,',
            NULL,
            '770.3 Kamus Fotografi, Ensiklopedia Fotografi, Konkordans Fotografi, Kamus Seni Komputer, Ensiklopedia Seni Komputer,',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '770' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Fotografi, Seni Komputer, Sinematografi, Videografi"},{"type":"note","text":"Konkordans Seni Komputer"}]'::jsonb,
            '[{"file":"Kelas 770-779.pdf","page":1,"raw_title":"770.3 Kamus Fotografi, Ensiklopedia Fotografi, Konkordans Fotografi, Kamus Seni Komputer, Ensiklopedia Seni Komputer,"}]'::jsonb,
            1,
            'Konkordans Seni Komputer'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '770.5'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '770.5',
            'Terbitan Berseri Fotografi dan Seni Komputer, Terbitan Berkala Fotografi dan Seni Komputer',
            NULL,
            '770.5 Terbitan Berseri Fotografi dan Seni Komputer, Terbitan Berkala Fotografi dan Seni Komputer',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '770' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Fotografi, Seni Komputer, Sinematografi, Videografi"},{"type":"note","text":"Majalah fotografi, jurnal fotografi, buletin fotografi, majalah seni komputer, jurnal seni komputer, buletin seni komputer masuk ke kelas"},{"type":"note","text":"ini."}]'::jsonb,
            '[{"file":"Kelas 770-779.pdf","page":1,"raw_title":"770.5 Terbitan Berseri Fotografi dan Seni Komputer, Terbitan Berkala Fotografi dan Seni Komputer"}]'::jsonb,
            1,
            'Majalah fotografi, jurnal fotografi, buletin fotografi, majalah seni komputer, jurnal seni komputer, buletin seni komputer masuk ke kelas
ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '770.05'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '770.05',
            'Terbitan Berseri Sinematografi dan Videografi, Terbitan Berkala Sinematografi dan Videografi',
            NULL,
            '770.05 Terbitan Berseri Sinematografi dan Videografi, Terbitan Berkala Sinematografi dan Videografi',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '770' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Fotografi, Seni Komputer, Sinematografi, Videografi"},{"type":"note","text":"Majalah sinematografi dan videografi, jurnal sinematografi dan videografi, buletin videografi dan videografi masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 770-779.pdf","page":5,"raw_title":"770.05 Terbitan Berseri Sinematografi dan Videografi, Terbitan Berkala Sinematografi dan Videografi"}]'::jsonb,
            5,
            'Majalah sinematografi dan videografi, jurnal sinematografi dan videografi, buletin videografi dan videografi masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '770.7'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '770.7',
            'Pendidikan Fotografi, Pendidikan Seni Komputer, Pelatihan Fotografi, Pelatihan Seni Komputer',
            NULL,
            '770.7 Pendidikan Fotografi, Pendidikan Seni Komputer, Pelatihan Fotografi, Pelatihan Seni Komputer',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '770' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Fotografi, Seni Komputer, Sinematografi, Videografi"}]'::jsonb,
            '[{"file":"Kelas 770-779.pdf","page":2,"raw_title":"770.7 Pendidikan Fotografi, Pendidikan Seni Komputer, Pelatihan Fotografi, Pelatihan Seni Komputer"}]'::jsonb,
            2,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '770.9'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '770.9',
            'Sejarah Fotografi dan Seni Komputer, Lokasi Geografis Tertentu Fotografi dan Seni Komputer',
            NULL,
            '770.9 Sejarah Fotografi dan Seni Komputer, Lokasi Geografis Tertentu Fotografi dan Seni Komputer',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '770' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Fotografi, Seni Komputer, Sinematografi, Videografi"},{"type":"note","text":"Tambahkan notasi dari Tabel 2 atau Tabel 2 Perluasan Wilayah Indonesia apabila diperlukan."},{"type":"example","text":"Contoh: fotografi dan seni komputer di Indonesia 770.9598; sejarah fotografi dan seni komputer di Indonesia 770.9598."}]'::jsonb,
            '[{"file":"Kelas 770-779.pdf","page":2,"raw_title":"770.9 Sejarah Fotografi dan Seni Komputer, Lokasi Geografis Tertentu Fotografi dan Seni Komputer"}]'::jsonb,
            2,
            'Tambahkan notasi dari Tabel 2 atau Tabel 2 Perluasan Wilayah Indonesia apabila diperlukan.
Contoh: fotografi dan seni komputer di Indonesia 770.9598; sejarah fotografi dan seni komputer di Indonesia 770.9598.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '771'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '771',
            'Teknik Fotografi, Prosedur Fotografi',
            NULL,
            '771 Teknik Fotografi, Prosedur Fotografi',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '770' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Fotografi, Seni Komputer, Sinematografi, Videografi"},{"type":"note","text":"Alat-alat, perlengkapan, dan bahan fotografi masuk ke kelas ini."},{"type":"note","text":"Karya komprehensif tentang teknik fotografi masuk ke kelas ini."},{"type":"note","text":"Begitu juga teknik memotret, teknik mengambil gambar foto."}]'::jsonb,
            '[{"file":"Kelas 770-779.pdf","page":2,"raw_title":"771 Teknik Fotografi, Prosedur Fotografi"}]'::jsonb,
            2,
            'Alat-alat, perlengkapan, dan bahan fotografi masuk ke kelas ini.
Karya komprehensif tentang teknik fotografi masuk ke kelas ini.
Begitu juga teknik memotret, teknik mengambil gambar foto.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '772'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '772',
            'Proses Fotografi dengan Garam Metalik',
            NULL,
            '772 Proses Fotografi dengan Garam Metalik',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '770' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Fotografi, Seni Komputer, Sinematografi, Videografi"}]'::jsonb,
            '[{"file":"Kelas 770-779.pdf","page":3,"raw_title":"772 Proses Fotografi dengan Garam Metalik"}]'::jsonb,
            3,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '773'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '773',
            'Proses Pencetakan Foto dengan Pigmen, Proses Pencetakan Foto Zaman Awal Fotografi',
            NULL,
            '773 Proses Pencetakan Foto dengan Pigmen, Proses Pencetakan Foto Zaman Awal Fotografi',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '770' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Fotografi, Seni Komputer, Sinematografi, Videografi"}]'::jsonb,
            '[{"file":"Kelas 770-779.pdf","page":3,"raw_title":"773 Proses Pencetakan Foto dengan Pigmen, Proses Pencetakan Foto Zaman Awal Fotografi"}]'::jsonb,
            3,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '774'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '774',
            'Holografi',
            NULL,
            '774 Holografi',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '770' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Fotografi, Seni Komputer, Sinematografi, Videografi"},{"type":"note","text":"Holografi: fotografi dengan menggunakan pola interferens yang dihasilkan oleh gelombang cahaya."},{"type":"note","text":"Karya komprehensif tentang holografi dan hologram masuk ke kelas ini."},{"type":"note","text":"Begitu juga seni hologram."}]'::jsonb,
            '[{"file":"Kelas 770-779.pdf","page":4,"raw_title":"774 Holografi"}]'::jsonb,
            4,
            'Holografi: fotografi dengan menggunakan pola interferens yang dihasilkan oleh gelombang cahaya.
Karya komprehensif tentang holografi dan hologram masuk ke kelas ini.
Begitu juga seni hologram.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '776'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '776',
            'Seni Komputer, Seni Digital',
            NULL,
            '776 Seni Komputer, Seni Digital',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '770' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Fotografi, Seni Komputer, Sinematografi, Videografi"},{"type":"note","text":"Karya komprehensif tentang seni komputer masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 770-779.pdf","page":4,"raw_title":"776 Seni Komputer, Seni Digital"}]'::jsonb,
            4,
            'Karya komprehensif tentang seni komputer masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '777'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '777',
            'Sinematografi dan Videografi',
            NULL,
            '777 Sinematografi dan Videografi',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '770' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Fotografi, Seni Komputer, Sinematografi, Videografi"},{"type":"note","text":"Karya komprehensif tentang produksi pembuatan film, sinema, dan video masuk ke kelas ini."},{"type":"note","text":"Begitu juga pembuatan sinetron, pembuatan home video, pembuatan film amatir, pembuatan video amatir, studio produksi film dan"},{"type":"note","text":"video, rumah produksi film dan video, perfilman."}]'::jsonb,
            '[{"file":"Kelas 770-779.pdf","page":5,"raw_title":"777 Sinematografi dan Videografi"}]'::jsonb,
            5,
            'Karya komprehensif tentang produksi pembuatan film, sinema, dan video masuk ke kelas ini.
Begitu juga pembuatan sinetron, pembuatan home video, pembuatan film amatir, pembuatan video amatir, studio produksi film dan
video, rumah produksi film dan video, perfilman.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '778'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '778',
            'Bidang-bidang Khusus Seni Fotografi',
            NULL,
            '778 Bidang-bidang Khusus Seni Fotografi',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '770' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Fotografi, Seni Komputer, Sinematografi, Videografi"}]'::jsonb,
            '[{"file":"Kelas 770-779.pdf","page":7,"raw_title":"778 Bidang-bidang Khusus Seni Fotografi"}]'::jsonb,
            7,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '779'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '779',
            'Hasil-hasil Fotografi',
            NULL,
            '779 Hasil-hasil Fotografi',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '770' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Fotografi, Seni Komputer, Sinematografi, Videografi"},{"type":"note","text":"Karya komprehensif tentang flimstrip dan silde masuk ke kelas ini."},{"type":"note","text":"Begitu juga gambar digital, foto, album foto, kumpulan foto, tansparansi."}]'::jsonb,
            '[{"file":"Kelas 770-779.pdf","page":9,"raw_title":"779 Hasil-hasil Fotografi"}]'::jsonb,
            9,
            'Karya komprehensif tentang flimstrip dan silde masuk ke kelas ini.
Begitu juga gambar digital, foto, album foto, kumpulan foto, tansparansi.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '770.72'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '770.72',
            'Riset Penelitian Fotografi, Riset Penelitian Seni Komputer',
            NULL,
            '770.72 Riset Penelitian Fotografi, Riset Penelitian Seni Komputer',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '770.7' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Fotografi, Seni Komputer, Sinematografi, Videografi"},{"type":"note","text":"Eksperimen fotografi, eksperimen seni komputer masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 770-779.pdf","page":2,"raw_title":"770.72 Riset Penelitian Fotografi, Riset Penelitian Seni Komputer"}]'::jsonb,
            2,
            'Eksperimen fotografi, eksperimen seni komputer masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '770.92'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '770.92',
            'Ahli Fotografi, Fotografer',
            NULL,
            '770.92 Ahli Fotografi, Fotografer',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '770.9' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Fotografi, Seni Komputer, Sinematografi, Videografi"},{"type":"note","text":"Nomor opsional: 927.7 untuk biografi ahli fotografi, biografi fotografer."},{"type":"note","text":"Teknik dan Prosedur Fotografi"}]'::jsonb,
            '[{"file":"Kelas 770-779.pdf","page":2,"raw_title":"770.92 Ahli Fotografi, Fotografer"}]'::jsonb,
            2,
            'Nomor opsional: 927.7 untuk biografi ahli fotografi, biografi fotografer.
Teknik dan Prosedur Fotografi'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '770.202'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '770.202',
            'Sinopsis Film',
            NULL,
            '770.202 Sinopsis Film',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '770.2' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Fotografi, Seni Komputer, Sinematografi, Videografi"},{"type":"note","text":"Sinopsis video masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 770-779.pdf","page":1,"raw_title":"770.202 Sinopsis Film"}]'::jsonb,
            1,
            'Sinopsis video masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '771.1'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '771.1',
            'Studio Foto, Laboratorium Foto, Kamar Gelap',
            NULL,
            '771.1 Studio Foto, Laboratorium Foto, Kamar Gelap',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '771' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Fotografi, Seni Komputer, Sinematografi, Videografi"},{"type":"exclusion_note","text":"Jangan digunakan untuk proses pencucian foto di studio foto dan kamar gelap; kelaskan di 771.4."}]'::jsonb,
            '[{"file":"Kelas 770-779.pdf","page":2,"raw_title":"771.1 Studio Foto, Laboratorium Foto, Kamar Gelap"}]'::jsonb,
            2,
            'Jangan digunakan untuk proses pencucian foto di studio foto dan kamar gelap; kelaskan di 771.4.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '771.3'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '771.3',
            'Kamera dan Aksesoris Kamera',
            NULL,
            '771.3 Kamera dan Aksesoris Kamera',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '771' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Fotografi, Seni Komputer, Sinematografi, Videografi"},{"type":"note","text":"Kamera 35 mm single-lens reflex, kamera otomatis, kamera manual, kamera digital masuk ke kelas ini."},{"type":"note","text":"Begitu juga bagian-bagian lensa kamera, filter kamera, pengatur fokus dan exposure kamera, blitz/flash, tripod/penyangga kamera."},{"type":"exclusion_note","text":"Jangan digunakan untuk kamera perekam film dan video; kelaskan di 777.34."}]'::jsonb,
            '[{"file":"Kelas 770-779.pdf","page":2,"raw_title":"771.3 Kamera dan Aksesoris Kamera"}]'::jsonb,
            2,
            'Kamera 35 mm single-lens reflex, kamera otomatis, kamera manual, kamera digital masuk ke kelas ini.
Begitu juga bagian-bagian lensa kamera, filter kamera, pengatur fokus dan exposure kamera, blitz/flash, tripod/penyangga kamera.
Jangan digunakan untuk kamera perekam film dan video; kelaskan di 777.34.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '771.4'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '771.4',
            'Proses Pencucian dan Pencetakan Foto di Studio dan Kamar Gelap',
            NULL,
            '771.4 Proses Pencucian dan Pencetakan Foto di Studio dan Kamar Gelap',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '771' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Fotografi, Seni Komputer, Sinematografi, Videografi"},{"type":"note","text":"Klise/negatif foto masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 770-779.pdf","page":3,"raw_title":"771.4 Proses Pencucian dan Pencetakan Foto di Studio dan Kamar Gelap"}]'::jsonb,
            3,
            'Klise/negatif foto masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '771.5'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '771.5',
            'Bahan-bahan Kimia Fotografi',
            NULL,
            '771.5 Bahan-bahan Kimia Fotografi',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '771' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Fotografi, Seni Komputer, Sinematografi, Videografi"},{"type":"note","text":"Backing selulose, kertas foto, plate, film untuk foto masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 770-779.pdf","page":3,"raw_title":"771.5 Bahan-bahan Kimia Fotografi"}]'::jsonb,
            3,
            'Backing selulose, kertas foto, plate, film untuk foto masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '772.1'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '772.1',
            'Positif Langsung, Proses Fotografi Kuno, Proses Zaman Awal Fotografi',
            NULL,
            '772.1 Positif Langsung, Proses Fotografi Kuno, Proses Zaman Awal Fotografi',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '772' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Fotografi, Seni Komputer, Sinematografi, Videografi"},{"type":"note","text":"Proses daguerreotype, proses ferrotype, proses tintype, proses well-collodion, proses kallitype masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 770-779.pdf","page":3,"raw_title":"772.1 Positif Langsung, Proses Fotografi Kuno, Proses Zaman Awal Fotografi"}]'::jsonb,
            3,
            'Proses daguerreotype, proses ferrotype, proses tintype, proses well-collodion, proses kallitype masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '772.3'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '772.3',
            'Proses Platinotype',
            NULL,
            '772.3 Proses Platinotype',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '772' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Fotografi, Seni Komputer, Sinematografi, Videografi"},{"type":"note","text":"Proses pencetakan platinum masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 770-779.pdf","page":3,"raw_title":"772.3 Proses Platinotype"}]'::jsonb,
            3,
            'Proses pencetakan platinum masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '773.1'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '773.1',
            'Proses Karbon dan Karbro',
            NULL,
            '773.1 Proses Karbon dan Karbro',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '773' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Fotografi, Seni Komputer, Sinematografi, Videografi"},{"type":"note","text":"Mariotype, ozotype, ozobrome masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 770-779.pdf","page":3,"raw_title":"773.1 Proses Karbon dan Karbro"}]'::jsonb,
            3,
            'Mariotype, ozotype, ozobrome masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '773.2'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '773.2',
            'Proses Menggunakan Bubuk',
            NULL,
            '773.2 Proses Menggunakan Bubuk',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '773' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Fotografi, Seni Komputer, Sinematografi, Videografi"},{"type":"note","text":"Proses peppertype masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 770-779.pdf","page":3,"raw_title":"773.2 Proses Menggunakan Bubuk"}]'::jsonb,
            3,
            'Proses peppertype masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '773.3'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '773.3',
            'Proses Imbibisi',
            NULL,
            '773.3 Proses Imbibisi',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '773' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Fotografi, Seni Komputer, Sinematografi, Videografi"}]'::jsonb,
            '[{"file":"Kelas 770-779.pdf","page":3,"raw_title":"773.3 Proses Imbibisi"}]'::jsonb,
            3,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '773.5'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '773.5',
            'Proses Gum-bichromate',
            NULL,
            '773.5 Proses Gum-bichromate',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '773' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Fotografi, Seni Komputer, Sinematografi, Videografi"}]'::jsonb,
            '[{"file":"Kelas 770-779.pdf","page":3,"raw_title":"773.5 Proses Gum-bichromate"}]'::jsonb,
            3,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '773.6'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '773.6',
            'Proses Fotokeramik dan Fotoenamel',
            NULL,
            '773.6 Proses Fotokeramik dan Fotoenamel',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '773' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Fotografi, Seni Komputer, Sinematografi, Videografi"}]'::jsonb,
            '[{"file":"Kelas 770-779.pdf","page":4,"raw_title":"773.6 Proses Fotokeramik dan Fotoenamel"}]'::jsonb,
            4,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '773.7'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '773.7',
            'Proses Diazotype',
            NULL,
            '773.7 Proses Diazotype',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '773' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Fotografi, Seni Komputer, Sinematografi, Videografi"}]'::jsonb,
            '[{"file":"Kelas 770-779.pdf","page":4,"raw_title":"773.7 Proses Diazotype"}]'::jsonb,
            4,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '773.8'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '773.8',
            'Proses Pencetakan Foto Menggunakan Minyak Khusus',
            NULL,
            '773.8 Proses Pencetakan Foto Menggunakan Minyak Khusus',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '773' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Fotografi, Seni Komputer, Sinematografi, Videografi"}]'::jsonb,
            '[{"file":"Kelas 770-779.pdf","page":4,"raw_title":"773.8 Proses Pencetakan Foto Menggunakan Minyak Khusus"}]'::jsonb,
            4,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '774.0153'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '774.0153',
            'Prinsip-prinsip Holografi',
            NULL,
            '774.0153 Prinsip-prinsip Holografi',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '774' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Fotografi, Seni Komputer, Sinematografi, Videografi"},{"type":"note","text":"Seni Komputer, Seni Digital"}]'::jsonb,
            '[{"file":"Kelas 770-779.pdf","page":4,"raw_title":"774.0153 Prinsip-prinsip Holografi"}]'::jsonb,
            4,
            'Seni Komputer, Seni Digital'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '776.2'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '776.2',
            'Tampilan Grafis dalam Seni Komputer',
            NULL,
            '776.2 Tampilan Grafis dalam Seni Komputer',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '776' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Fotografi, Seni Komputer, Sinematografi, Videografi"}]'::jsonb,
            '[{"file":"Kelas 770-779.pdf","page":4,"raw_title":"776.2 Tampilan Grafis dalam Seni Komputer"}]'::jsonb,
            4,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '776.6'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '776.6',
            'Animasi dan Video dalam Seni Komputer',
            NULL,
            '776.6 Animasi dan Video dalam Seni Komputer',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '776' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Fotografi, Seni Komputer, Sinematografi, Videografi"}]'::jsonb,
            '[{"file":"Kelas 770-779.pdf","page":4,"raw_title":"776.6 Animasi dan Video dalam Seni Komputer"}]'::jsonb,
            4,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '776.7'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '776.7',
            'Multimedia dalam Seni Komputer',
            NULL,
            '776.7 Multimedia dalam Seni Komputer',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '776' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Fotografi, Seni Komputer, Sinematografi, Videografi"},{"type":"note","text":"Sinematografi dan Videografi"}]'::jsonb,
            '[{"file":"Kelas 770-779.pdf","page":4,"raw_title":"776.7 Multimedia dalam Seni Komputer"}]'::jsonb,
            4,
            'Sinematografi dan Videografi'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '776.092'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '776.092',
            'Ahli Seni Komputer',
            NULL,
            '776.092 Ahli Seni Komputer',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '776' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Fotografi, Seni Komputer, Sinematografi, Videografi"},{"type":"note","text":"Nomor opsional: 927.76 biografi ahli seni komputer."}]'::jsonb,
            '[{"file":"Kelas 770-779.pdf","page":4,"raw_title":"776.092 Ahli Seni Komputer"}]'::jsonb,
            4,
            'Nomor opsional: 927.76 biografi ahli seni komputer.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '777.01 - 777.09'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '777.01 - 777.09',
            'Subdivisi Standar dari Sinematografi dan Videografi',
            NULL,
            '777.01 - 777.09 Subdivisi Standar dari Sinematografi dan Videografi',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '777' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'number_range',
            'verified',
            'pending',
            TRUE,
            FALSE,
            '[{"type":"group_header","text":"Fotografi, Seni Komputer, Sinematografi, Videografi"}]'::jsonb,
            '[{"file":"Kelas 770-779.pdf","page":5,"raw_title":"777.01 - 777.09 Subdivisi Standar dari Sinematografi dan Videografi"}]'::jsonb,
            5,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '777.03'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '777.03',
            'Kamus Sinematografi dan Videografi, Ensiklopedia Sinematografi dan Videografi, Konkordans Sinematografi dan',
            NULL,
            '777.03 Kamus Sinematografi dan Videografi, Ensiklopedia Sinematografi dan Videografi, Konkordans Sinematografi dan',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '777' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Fotografi, Seni Komputer, Sinematografi, Videografi"},{"type":"note","text":"Videografi"}]'::jsonb,
            '[{"file":"Kelas 770-779.pdf","page":5,"raw_title":"777.03 Kamus Sinematografi dan Videografi, Ensiklopedia Sinematografi dan Videografi, Konkordans Sinematografi dan"}]'::jsonb,
            5,
            'Videografi'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '777.3'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '777.3',
            'Alat-alat, Perlengkapan, Bahan-bahan Sinematografi dan Videografi',
            NULL,
            '777.3 Alat-alat, Perlengkapan, Bahan-bahan Sinematografi dan Videografi',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '777' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Fotografi, Seni Komputer, Sinematografi, Videografi"},{"type":"note","text":"Alat, perlengkapan, dan bahan pembuatan film dan video masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 770-779.pdf","page":5,"raw_title":"777.3 Alat-alat, Perlengkapan, Bahan-bahan Sinematografi dan Videografi"}]'::jsonb,
            5,
            'Alat, perlengkapan, dan bahan pembuatan film dan video masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '777.5'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '777.5',
            'Elemen dan Mode Sinematografi dan Videografi',
            NULL,
            '777.5 Elemen dan Mode Sinematografi dan Videografi',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '777' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Fotografi, Seni Komputer, Sinematografi, Videografi"}]'::jsonb,
            '[{"file":"Kelas 770-779.pdf","page":6,"raw_title":"777.5 Elemen dan Mode Sinematografi dan Videografi"}]'::jsonb,
            6,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '777.7'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '777.7',
            'Pembuatan Film Animasi',
            NULL,
            '777.7 Pembuatan Film Animasi',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '777' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Fotografi, Seni Komputer, Sinematografi, Videografi"},{"type":"note","text":"Pembuatan film kartun masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 770-779.pdf","page":6,"raw_title":"777.7 Pembuatan Film Animasi"}]'::jsonb,
            6,
            'Pembuatan film kartun masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '777.8'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '777.8',
            'Sinematografi dan Videografi tentang Objek Tertentu',
            NULL,
            '777.8 Sinematografi dan Videografi tentang Objek Tertentu',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '777' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Fotografi, Seni Komputer, Sinematografi, Videografi"},{"type":"note","text":"Pembuatan film dan video tentang objek tertentu masuk ke kelas ini."},{"type":"note","text":"Begitu juga pembuatan film dan video tentang alam, pembuatan film dan video tentang hewan, pembuatan film dan video tentang"},{"type":"note","text":"tumbuhan, dan lain-lain."}]'::jsonb,
            '[{"file":"Kelas 770-779.pdf","page":6,"raw_title":"777.8 Sinematografi dan Videografi tentang Objek Tertentu"}]'::jsonb,
            6,
            'Pembuatan film dan video tentang objek tertentu masuk ke kelas ini.
Begitu juga pembuatan film dan video tentang alam, pembuatan film dan video tentang hewan, pembuatan film dan video tentang
tumbuhan, dan lain-lain.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '777.09'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '777.09',
            'Sejarah Sinematografi dan Videografi, Lokasi Geografis Tertentu Sinematografi dan Videografi',
            NULL,
            '777.09 Sejarah Sinematografi dan Videografi, Lokasi Geografis Tertentu Sinematografi dan Videografi',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '777' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Fotografi, Seni Komputer, Sinematografi, Videografi"},{"type":"note","text":"Tambahkan notasi dari Tabel 2 atau Tabel 2 Perluasan Wilayah Indonesia apabila diperlukan."},{"type":"example","text":"Contoh: sinematografi dan videografi di Indonesia 770.9598; sejarah sinematografi dan videografi di Indonesia 770.9598."}]'::jsonb,
            '[{"file":"Kelas 770-779.pdf","page":5,"raw_title":"777.09 Sejarah Sinematografi dan Videografi, Lokasi Geografis Tertentu Sinematografi dan Videografi"}]'::jsonb,
            5,
            'Tambahkan notasi dari Tabel 2 atau Tabel 2 Perluasan Wilayah Indonesia apabila diperlukan.
Contoh: sinematografi dan videografi di Indonesia 770.9598; sejarah sinematografi dan videografi di Indonesia 770.9598.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '777.9'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '777.9',
            'Efek Khusus Sinematografi dan Videografi',
            NULL,
            '777.9 Efek Khusus Sinematografi dan Videografi',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '777' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Fotografi, Seni Komputer, Sinematografi, Videografi"},{"type":"note","text":"Spesial efek film dan video, trik film dan video masuk ke kelas ini."},{"type":"note","text":"Begitu juga computer generated imagery/CGI."},{"type":"note","text":"Bidang-bidang Khusus Seni Fotografi"}]'::jsonb,
            '[{"file":"Kelas 770-779.pdf","page":7,"raw_title":"777.9 Efek Khusus Sinematografi dan Videografi"}]'::jsonb,
            7,
            'Spesial efek film dan video, trik film dan video masuk ke kelas ini.
Begitu juga computer generated imagery/CGI.
Bidang-bidang Khusus Seni Fotografi'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '778.3'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '778.3',
            'Fotopsikografi',
            NULL,
            '778.3 Fotopsikografi',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '778' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Fotografi, Seni Komputer, Sinematografi, Videografi"},{"type":"note","text":"Fotografi Kirlian masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 770-779.pdf","page":7,"raw_title":"778.3 Fotopsikografi"}]'::jsonb,
            7,
            'Fotografi Kirlian masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '778.4'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '778.4',
            'Fotografi Proyeksi Stereoskopis',
            NULL,
            '778.4 Fotografi Proyeksi Stereoskopis',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '778' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Fotografi, Seni Komputer, Sinematografi, Videografi"}]'::jsonb,
            '[{"file":"Kelas 770-779.pdf","page":8,"raw_title":"778.4 Fotografi Proyeksi Stereoskopis"}]'::jsonb,
            8,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '778.6'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '778.6',
            'Fotografi Warna, Fotografi Berwarna',
            NULL,
            '778.6 Fotografi Warna, Fotografi Berwarna',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '778' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Fotografi, Seni Komputer, Sinematografi, Videografi"}]'::jsonb,
            '[{"file":"Kelas 770-779.pdf","page":8,"raw_title":"778.6 Fotografi Warna, Fotografi Berwarna"}]'::jsonb,
            8,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '778.7'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '778.7',
            'Fotografi dengan Kondisi Khusus',
            NULL,
            '778.7 Fotografi dengan Kondisi Khusus',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '778' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Fotografi, Seni Komputer, Sinematografi, Videografi"}]'::jsonb,
            '[{"file":"Kelas 770-779.pdf","page":8,"raw_title":"778.7 Fotografi dengan Kondisi Khusus"}]'::jsonb,
            8,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '778.8'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '778.8',
            'Spesial Efek Fotografi dan Trik Fotografi',
            NULL,
            '778.8 Spesial Efek Fotografi dan Trik Fotografi',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '778' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Fotografi, Seni Komputer, Sinematografi, Videografi"},{"type":"note","text":"Efek foto masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 770-779.pdf","page":9,"raw_title":"778.8 Spesial Efek Fotografi dan Trik Fotografi"}]'::jsonb,
            9,
            'Efek foto masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '778.9'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '778.9',
            'Fotografi dengan Subjek Tertentu',
            NULL,
            '778.9 Fotografi dengan Subjek Tertentu',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '778' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Fotografi, Seni Komputer, Sinematografi, Videografi"}]'::jsonb,
            '[{"file":"Kelas 770-779.pdf","page":9,"raw_title":"778.9 Fotografi dengan Subjek Tertentu"}]'::jsonb,
            9,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '777.34'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '777.34',
            'Kamera Perekam untuk Film dan Video',
            NULL,
            '777.34 Kamera Perekam untuk Film dan Video',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '777.3' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Fotografi, Seni Komputer, Sinematografi, Videografi"},{"type":"note","text":"Handycam, kamera shooting masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 770-779.pdf","page":6,"raw_title":"777.34 Kamera Perekam untuk Film dan Video"}]'::jsonb,
            6,
            'Handycam, kamera shooting masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '777.36'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '777.36',
            'Alat Perekam Suara untuk Film dan Video',
            NULL,
            '777.36 Alat Perekam Suara untuk Film dan Video',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '777.3' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Fotografi, Seni Komputer, Sinematografi, Videografi"}]'::jsonb,
            '[{"file":"Kelas 770-779.pdf","page":6,"raw_title":"777.36 Alat Perekam Suara untuk Film dan Video"}]'::jsonb,
            6,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '777.38'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '777.38',
            'Format Rekaman',
            NULL,
            '777.38 Format Rekaman',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '777.3' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Fotografi, Seni Komputer, Sinematografi, Videografi"},{"type":"note","text":"Format VCD, format DVD masuk ke kelas ini."},{"type":"note","text":"Begitu juga blue ray."}]'::jsonb,
            '[{"file":"Kelas 770-779.pdf","page":6,"raw_title":"777.38 Format Rekaman"}]'::jsonb,
            6,
            'Format VCD, format DVD masuk ke kelas ini.
Begitu juga blue ray.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '777.52'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '777.52',
            'Tata Pencahayaan Sinematografi dan Videografi',
            NULL,
            '777.52 Tata Pencahayaan Sinematografi dan Videografi',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '777.5' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Fotografi, Seni Komputer, Sinematografi, Videografi"}]'::jsonb,
            '[{"file":"Kelas 770-779.pdf","page":6,"raw_title":"777.52 Tata Pencahayaan Sinematografi dan Videografi"}]'::jsonb,
            6,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '777.53'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '777.53',
            'Tata Suara Sinematografi dan Videografi',
            NULL,
            '777.53 Tata Suara Sinematografi dan Videografi',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '777.5' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Fotografi, Seni Komputer, Sinematografi, Videografi"}]'::jsonb,
            '[{"file":"Kelas 770-779.pdf","page":6,"raw_title":"777.53 Tata Suara Sinematografi dan Videografi"}]'::jsonb,
            6,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '777.55'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '777.55',
            'Editing dan Paska Produksi Sinematografi dan Videografi',
            NULL,
            '777.55 Editing dan Paska Produksi Sinematografi dan Videografi',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '777.5' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Fotografi, Seni Komputer, Sinematografi, Videografi"},{"type":"note","text":"Editing film dan video, paska produksi film dan video masuk ke kelas ini."},{"type":"note","text":"Begitu juga pemberian judul, sulih suara."}]'::jsonb,
            '[{"file":"Kelas 770-779.pdf","page":6,"raw_title":"777.55 Editing dan Paska Produksi Sinematografi dan Videografi"}]'::jsonb,
            6,
            'Editing film dan video, paska produksi film dan video masuk ke kelas ini.
Begitu juga pemberian judul, sulih suara.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '777.58'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '777.58',
            'Preservasi, Penyimpanan, dan Restorasi Sinematografi dan Videografi',
            NULL,
            '777.58 Preservasi, Penyimpanan, dan Restorasi Sinematografi dan Videografi',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '777.5' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Fotografi, Seni Komputer, Sinematografi, Videografi"},{"type":"note","text":"Preservasi, penyimpanan, dan restorasi film dan video masuk ke kelas ini."},{"type":"note","text":"Begitu juga distribusi film dan video."}]'::jsonb,
            '[{"file":"Kelas 770-779.pdf","page":6,"raw_title":"777.58 Preservasi, Penyimpanan, dan Restorasi Sinematografi dan Videografi"}]'::jsonb,
            6,
            'Preservasi, penyimpanan, dan restorasi film dan video masuk ke kelas ini.
Begitu juga distribusi film dan video.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '777.092'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '777.092',
            'Ahli Sinematografi, Ahli Videografi, Sinematografer, Videografer',
            NULL,
            '777.092 Ahli Sinematografi, Ahli Videografi, Sinematografer, Videografer',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '777.09' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Fotografi, Seni Komputer, Sinematografi, Videografi"},{"type":"note","text":"Nomor opsional: 927.77 biografi ahli sinematografi dan videografi."},{"type":"note","text":"Sineas masuk ke kelas ini."},{"type":"note","text":"Alat-alat, Perlengkapan, Bahan-bahan Sinematografi dan Videografi"}]'::jsonb,
            '[{"file":"Kelas 770-779.pdf","page":5,"raw_title":"777.092 Ahli Sinematografi, Ahli Videografi, Sinematografer, Videografer"}]'::jsonb,
            5,
            'Nomor opsional: 927.77 biografi ahli sinematografi dan videografi.
Sineas masuk ke kelas ini.
Alat-alat, Perlengkapan, Bahan-bahan Sinematografi dan Videografi'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '778.31'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '778.31',
            'Fotomikrografi',
            NULL,
            '778.31 Fotomikrografi',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '778.3' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Fotografi, Seni Komputer, Sinematografi, Videografi"},{"type":"note","text":"Mikrofilm masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 770-779.pdf","page":7,"raw_title":"778.31 Fotomikrografi"}]'::jsonb,
            7,
            'Mikrofilm masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '778.32'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '778.32',
            'Fotografi dalam Fokus Tertentu',
            NULL,
            '778.32 Fotografi dalam Fokus Tertentu',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '778.3' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Fotografi, Seni Komputer, Sinematografi, Videografi"},{"type":"note","text":"Blur, bokeh masuk ke kelas ini."},{"type":"note","text":"Begitu juga foto selfie, foto wefie, swafoto."}]'::jsonb,
            '[{"file":"Kelas 770-779.pdf","page":7,"raw_title":"778.32 Fotografi dalam Fokus Tertentu"}]'::jsonb,
            7,
            'Blur, bokeh masuk ke kelas ini.
Begitu juga foto selfie, foto wefie, swafoto.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '778.34'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '778.34',
            'Fotografi Inframerah',
            NULL,
            '778.34 Fotografi Inframerah',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '778.3' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Fotografi, Seni Komputer, Sinematografi, Videografi"},{"type":"note","text":"Karya interdisipliner untuk fotografi inframerah masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 770-779.pdf","page":8,"raw_title":"778.34 Fotografi Inframerah"}]'::jsonb,
            8,
            'Karya interdisipliner untuk fotografi inframerah masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '778.35'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '778.35',
            'Fotografi Udara, Fotografi Angkasa',
            NULL,
            '778.35 Fotografi Udara, Fotografi Angkasa',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '778.3' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Fotografi, Seni Komputer, Sinematografi, Videografi"}]'::jsonb,
            '[{"file":"Kelas 770-779.pdf","page":8,"raw_title":"778.35 Fotografi Udara, Fotografi Angkasa"}]'::jsonb,
            8,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '778.36'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '778.36',
            'Fotografi Panorama',
            NULL,
            '778.36 Fotografi Panorama',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '778.3' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Fotografi, Seni Komputer, Sinematografi, Videografi"}]'::jsonb,
            '[{"file":"Kelas 770-779.pdf","page":8,"raw_title":"778.36 Fotografi Panorama"}]'::jsonb,
            8,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '778.37'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '778.37',
            'Fotografi Kecepatan Tinggi',
            NULL,
            '778.37 Fotografi Kecepatan Tinggi',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '778.3' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Fotografi, Seni Komputer, Sinematografi, Videografi"}]'::jsonb,
            '[{"file":"Kelas 770-779.pdf","page":8,"raw_title":"778.37 Fotografi Kecepatan Tinggi"}]'::jsonb,
            8,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '778.62'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '778.62',
            'Fotografi Monokrom',
            NULL,
            '778.62 Fotografi Monokrom',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '778.6' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Fotografi, Seni Komputer, Sinematografi, Videografi"},{"type":"note","text":"Orthochromatic, panchromatic masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 770-779.pdf","page":8,"raw_title":"778.62 Fotografi Monokrom"}]'::jsonb,
            8,
            'Orthochromatic, panchromatic masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '778.71'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '778.71',
            'Fotografi Luar Ruangan',
            NULL,
            '778.71 Fotografi Luar Ruangan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '778.7' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Fotografi, Seni Komputer, Sinematografi, Videografi"},{"type":"note","text":"Fotografi di bawah sinar matahari langsung, fotografi di malam hari masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 770-779.pdf","page":8,"raw_title":"778.71 Fotografi Luar Ruangan"}]'::jsonb,
            8,
            'Fotografi di bawah sinar matahari langsung, fotografi di malam hari masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '778.72'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '778.72',
            'Fotografi Dalam Ruangan',
            NULL,
            '778.72 Fotografi Dalam Ruangan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '778.7' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Fotografi, Seni Komputer, Sinematografi, Videografi"},{"type":"note","text":"Fotografi dengan cahaya buatan, fotografi di dalam studio masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 770-779.pdf","page":8,"raw_title":"778.72 Fotografi Dalam Ruangan"}]'::jsonb,
            8,
            'Fotografi dengan cahaya buatan, fotografi di dalam studio masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '778.73'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '778.73',
            'Fotografi di Bawah Air',
            NULL,
            '778.73 Fotografi di Bawah Air',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '778.7' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Fotografi, Seni Komputer, Sinematografi, Videografi"},{"type":"note","text":"Fotografi sambil menyelam masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 770-779.pdf","page":8,"raw_title":"778.73 Fotografi di Bawah Air"}]'::jsonb,
            8,
            'Fotografi sambil menyelam masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '778.75'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '778.75',
            'Fotografi pada Kondisi Ekstrem',
            NULL,
            '778.75 Fotografi pada Kondisi Ekstrem',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '778.7' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Fotografi, Seni Komputer, Sinematografi, Videografi"},{"type":"note","text":"Fotografi pada suhu sangat dingin, fotografi di daerah bersalju, fotografi di daerah gurun masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 770-779.pdf","page":8,"raw_title":"778.75 Fotografi pada Kondisi Ekstrem"}]'::jsonb,
            8,
            'Fotografi pada suhu sangat dingin, fotografi di daerah bersalju, fotografi di daerah gurun masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '778.322'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '778.322',
            'Telefotografi',
            NULL,
            '778.322 Telefotografi',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '778.32' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Fotografi, Seni Komputer, Sinematografi, Videografi"},{"type":"note","text":"Fotografi dengan lensa tele masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 770-779.pdf","page":7,"raw_title":"778.322 Telefotografi"}]'::jsonb,
            7,
            'Fotografi dengan lensa tele masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '778.324'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '778.324',
            'Fotografi Jarak Dekat',
            NULL,
            '778.324 Fotografi Jarak Dekat',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '778.32' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Fotografi, Seni Komputer, Sinematografi, Videografi"},{"type":"note","text":"Fotografi jarak dekat masuk ke kelas ini."},{"type":"note","text":"Begitu juga fotomakrografi, fotografi dengan lensa makro."}]'::jsonb,
            '[{"file":"Kelas 770-779.pdf","page":7,"raw_title":"778.324 Fotografi Jarak Dekat"}]'::jsonb,
            7,
            'Fotografi jarak dekat masuk ke kelas ini.
Begitu juga fotomakrografi, fotografi dengan lensa makro.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    RAISE NOTICE 'DDC 770–779 (Fotografi, Seni Komputer & Sinematografi) Selesai: % baru dimasukkan, % dilewati.', v_inserted_count, v_skipped_count;
END $$;
