-- ====================================================================
-- Maktabah Elektronik — DDC 900–999 Tingkat 2–3 [901 … 969] (Bagian 01 dari 30)
-- Total Entri: 160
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
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '901'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '901',
            'Filsafat dan Teori Sejarah',
            NULL,
            '901 Filsafat dan Teori Sejarah',
            2,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '900' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Sejarah, Sejarah Umum Kejadian"}]'::jsonb,
            '[{"file":"Kelas 900-909.pdf","page":1,"raw_title":"901 Filsafat dan Teori Sejarah"}]'::jsonb,
            1,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '901 - 909'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '901 - 909',
            'Subdivisi Standar dari Sejarah',
            NULL,
            '901 - 909 Subdivisi Standar dari Sejarah',
            2,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '900' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'number_range',
            'verified',
            'pending',
            TRUE,
            FALSE,
            '[{"type":"group_header","text":"Ilmu Sejarah, Sejarah Umum Kejadian"}]'::jsonb,
            '[{"file":"Kelas 900-909.pdf","page":1,"raw_title":"901 - 909 Subdivisi Standar dari Sejarah"}]'::jsonb,
            1,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '902'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '902',
            'Aneka Ragam Sejarah',
            NULL,
            '902 Aneka Ragam Sejarah',
            2,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '900' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Sejarah, Sejarah Umum Kejadian"}]'::jsonb,
            '[{"file":"Kelas 900-909.pdf","page":1,"raw_title":"902 Aneka Ragam Sejarah"}]'::jsonb,
            1,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '903'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '903',
            'Kamus Sejarah, Ensiklopedia Sejarah, Konkordans Sejarah',
            NULL,
            '903 Kamus Sejarah, Ensiklopedia Sejarah, Konkordans Sejarah',
            2,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '900' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Sejarah, Sejarah Umum Kejadian"}]'::jsonb,
            '[{"file":"Kelas 900-909.pdf","page":1,"raw_title":"903 Kamus Sejarah, Ensiklopedia Sejarah, Konkordans Sejarah"}]'::jsonb,
            1,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '904'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '904',
            'Petualangan, Kumpulan Peristiwa Tertentu',
            NULL,
            '904 Petualangan, Kumpulan Peristiwa Tertentu',
            2,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '900' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Sejarah, Sejarah Umum Kejadian"},{"type":"note","text":"Kumpulan kisah petualangan masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 900-909.pdf","page":1,"raw_title":"904 Petualangan, Kumpulan Peristiwa Tertentu"}]'::jsonb,
            1,
            'Kumpulan kisah petualangan masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '905'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '905',
            'Terbitan Berseri Sejarah, Terbitan Berkala Sejarah',
            NULL,
            '905 Terbitan Berseri Sejarah, Terbitan Berkala Sejarah',
            2,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '900' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Sejarah, Sejarah Umum Kejadian"},{"type":"note","text":"Majalah sejarah, jurnal sejarah, buletin sejarah masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 900-909.pdf","page":2,"raw_title":"905 Terbitan Berseri Sejarah, Terbitan Berkala Sejarah"}]'::jsonb,
            2,
            'Majalah sejarah, jurnal sejarah, buletin sejarah masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '906'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '906',
            'Organisasi dan Manajemen Sejarah',
            NULL,
            '906 Organisasi dan Manajemen Sejarah',
            2,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '900' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Sejarah, Sejarah Umum Kejadian"}]'::jsonb,
            '[{"file":"Kelas 900-909.pdf","page":2,"raw_title":"906 Organisasi dan Manajemen Sejarah"}]'::jsonb,
            2,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '907'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '907',
            'Pendidikan Sejarah, Pelatihan Sejarah',
            NULL,
            '907 Pendidikan Sejarah, Pelatihan Sejarah',
            2,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '900' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Sejarah, Sejarah Umum Kejadian"},{"type":"exclusion_note","text":"Jangan digunakan untuk pendidikan sejarah dunia kuno; kelaskan di 930.07 ."},{"type":"exclusion_note","text":"Jangan digunakan untuk pendidikan sejarah dunia modern di lokasi tertentu; kelaskan di 940.07 - 990.07 ."}]'::jsonb,
            '[{"file":"Kelas 900-909.pdf","page":2,"raw_title":"907 Pendidikan Sejarah, Pelatihan Sejarah"}]'::jsonb,
            2,
            'Jangan digunakan untuk pendidikan sejarah dunia kuno; kelaskan di 930.07 .
Jangan digunakan untuk pendidikan sejarah dunia modern di lokasi tertentu; kelaskan di 940.07 - 990.07 .'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '909'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '909',
            'Sejarah Dunia, Peradaban',
            NULL,
            '909 Sejarah Dunia, Peradaban',
            2,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '900' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Sejarah, Sejarah Umum Kejadian"},{"type":"note","text":"Sejarah umum dunia, sejarah dunia pada umumnya, sejarah peradaban dan kejadian tidak terbatas lokasi masuk ke kelas ini."},{"type":"exclusion_note","text":"Jangan digunakan untuk sejarah umum; kelaskan di 900 ."},{"type":"exclusion_note","text":"Jangan digunakan untuk sejarah umum dunia pada Abad Pertengahan; kelaskan di 909.07 ."},{"type":"exclusion_note","text":"Jangan digunakan untuk sejarah umum dunia modern; kelaskan di 909.08 ."},{"type":"exclusion_note","text":"Jangan digunakan untuk sejarah dunia kuno sampai dengan tahun 499; kelaskan di 930 ."},{"type":"exclusion_note","text":"Jangan digunakan untuk sejarah dunia modern di lokasi tertentu; kelaskan di 940 - 990 ."}]'::jsonb,
            '[{"file":"Kelas 900-909.pdf","page":2,"raw_title":"909 Sejarah Dunia, Peradaban"}]'::jsonb,
            2,
            'Sejarah umum dunia, sejarah dunia pada umumnya, sejarah peradaban dan kejadian tidak terbatas lokasi masuk ke kelas ini.
Jangan digunakan untuk sejarah umum; kelaskan di 900 .
Jangan digunakan untuk sejarah umum dunia pada Abad Pertengahan; kelaskan di 909.07 .
Jangan digunakan untuk sejarah umum dunia modern; kelaskan di 909.08 .
Jangan digunakan untuk sejarah dunia kuno sampai dengan tahun 499; kelaskan di 930 .
Jangan digunakan untuk sejarah dunia modern di lokasi tertentu; kelaskan di 940 - 990 .'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '910'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '910',
            'Geografi dan Perjalanan Wisata',
            NULL,
            '910 Geografi dan Perjalanan Wisata',
            2,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '900' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata"},{"type":"note","text":"Ilmu geografi, geografi umum masuk ke kelas ini."},{"type":"note","text":"Karya interdisipliner tentang perjalanan dan travelling masuk ke kelas ini."},{"type":"note","text":"Begitu juga turisme/karya interdisipliner tentang turisme."},{"type":"note","text":"Begitu juga ilmu pariwisata, kepariwisataan."}]'::jsonb,
            '[{"file":"Kelas 910-919.pdf","page":1,"raw_title":"910 Geografi dan Perjalanan Wisata"}]'::jsonb,
            1,
            'Ilmu geografi, geografi umum masuk ke kelas ini.
Karya interdisipliner tentang perjalanan dan travelling masuk ke kelas ini.
Begitu juga turisme/karya interdisipliner tentang turisme.
Begitu juga ilmu pariwisata, kepariwisataan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '920'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '920',
            'Biografi, Genealogi, Tanda Kehormatan',
            NULL,
            '920 Biografi, Genealogi, Tanda Kehormatan',
            2,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '900' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Biografi, Genealogi, Tanda Kehormatan"},{"type":"note","text":"Karya komprehensif tentang biografi, genealogi, tanda kehormatan masuk ke kelas ini."},{"type":"note","text":"Begitu juga autobiografi, obituari, buku harian."},{"type":"exclusion_note","text":"Jangan digunakan untuk obituari, autobiografi, buku catatan harian orang-orang dengan subjek tertentu; kelaskan di 920.1 ."},{"type":"exclusion_note","text":"Jangan digunakan untuk genealogi saja; kelaskan di 929.1 ."},{"type":"exclusion_note","text":"Jangan digunakan untuk insignia saja; kelaskan di 929.9 ."},{"type":"note","text":"Nomor opsional: kelaskan autobiografi orang-orang dengan subjek tertentu sesuai subjek masing-masing ditambah notasi -092 dari"},{"type":"note","text":"Tabel 1 ."},{"type":"example","text":"Contoh: ahli kimia 540.92 , dokter 610.92 ."},{"type":"note","text":"Nomor opsional: kelaskan biografi orang-orang dengan subjek tertentu sesuai subjek masing-masing ditambah notasi -092 dari Tabel 1 ."},{"type":"example","text":"Contoh: ahli kimia 540.92 , dokter 610.92 ."}]'::jsonb,
            '[{"file":"Kelas 920-929.pdf","page":1,"raw_title":"920 Biografi, Genealogi, Tanda Kehormatan"}]'::jsonb,
            1,
            'Karya komprehensif tentang biografi, genealogi, tanda kehormatan masuk ke kelas ini.
Begitu juga autobiografi, obituari, buku harian.
Jangan digunakan untuk obituari, autobiografi, buku catatan harian orang-orang dengan subjek tertentu; kelaskan di 920.1 .
Jangan digunakan untuk genealogi saja; kelaskan di 929.1 .
Jangan digunakan untuk insignia saja; kelaskan di 929.9 .
Nomor opsional: kelaskan autobiografi orang-orang dengan subjek tertentu sesuai subjek masing-masing ditambah notasi -092 dari
Tabel 1 .
Contoh: ahli kimia 540.92 , dokter 610.92 .
Nomor opsional: kelaskan biografi orang-orang dengan subjek tertentu sesuai subjek masing-masing ditambah notasi -092 dari Tabel 1 .
Contoh: ahli kimia 540.92 , dokter 610.92 .'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '930'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '930',
            'Sejarah Dunia Kuno sampai Tahun 499 M',
            NULL,
            '930 Sejarah Dunia Kuno sampai Tahun 499 M',
            2,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '900' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Dunia Kuno sampai Tahun 499"},{"type":"note","text":"Karya interdisipliner tentang sejarah dunia kuno masuk ke kelas ini."},{"type":"exclusion_note","text":"Jangan digunakan untuk sejarah Asia kuno dan Asia Selatan kuno; kelaskan di 934 ."},{"type":"exclusion_note","text":"Jangan digunakan untuk sejarah Asia Minor kuno; kelaskan di 939.2 ."},{"type":"exclusion_note","text":"Jangan digunakan untuk sejarah Asia Tengah kuno; kelaskan di 939.6 ."},{"type":"exclusion_note","text":"Jangan digunakan untuk sejarah Afrika Utara kuno; kelaskan di 939.7 ."},{"type":"exclusion_note","text":"Jangan digunakan untuk sejarah Amerika Utara kuno; kelaskan di 970.011 ."},{"type":"exclusion_note","text":"Jangan digunakan untuk sejarah Amerika Tengah kuno; kelaskan di 972.016 ."},{"type":"exclusion_note","text":"Jangan digunakan untuk sejarah Amerika Selatan kuno; kelaskan di 980.012 ."}]'::jsonb,
            '[{"file":"Kelas 930-939.pdf","page":1,"raw_title":"930 Sejarah Dunia Kuno sampai Tahun 499 M"}]'::jsonb,
            1,
            'Karya interdisipliner tentang sejarah dunia kuno masuk ke kelas ini.
Jangan digunakan untuk sejarah Asia kuno dan Asia Selatan kuno; kelaskan di 934 .
Jangan digunakan untuk sejarah Asia Minor kuno; kelaskan di 939.2 .
Jangan digunakan untuk sejarah Asia Tengah kuno; kelaskan di 939.6 .
Jangan digunakan untuk sejarah Afrika Utara kuno; kelaskan di 939.7 .
Jangan digunakan untuk sejarah Amerika Utara kuno; kelaskan di 970.011 .
Jangan digunakan untuk sejarah Amerika Tengah kuno; kelaskan di 972.016 .
Jangan digunakan untuk sejarah Amerika Selatan kuno; kelaskan di 980.012 .'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '940'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '940',
            'Sejarah Eropa',
            NULL,
            '940 Sejarah Eropa',
            2,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '900' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Eropa"},{"type":"note","text":"Karya komprehensif tentang sejarah dunia modern masuk ke kelas ini."},{"type":"note","text":"Begitu juga karya komprehensif tentang sejarah Eropa Barat modern."}]'::jsonb,
            '[{"file":"Kelas 940-949.pdf","page":1,"raw_title":"940 Sejarah Eropa"}]'::jsonb,
            1,
            'Karya komprehensif tentang sejarah dunia modern masuk ke kelas ini.
Begitu juga karya komprehensif tentang sejarah Eropa Barat modern.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '950'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '950',
            'Sejarah Asia',
            NULL,
            '950 Sejarah Asia',
            2,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '900' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Asia"},{"type":"note","text":"karya komprehensif tentang sejarah Asia modern masuk ke kelas ini"},{"type":"exclusion_note","text":"Jangan digunakan untuk sejarah Asia Selatan; kelaskan di 954"},{"type":"exclusion_note","text":"Jangan digunakan untuk sejarah Asia Tengah; kelaskan di 958"},{"type":"exclusion_note","text":"Jangan digunakan untuk sejarah Asia Tenggara; kelaskan di 959"}]'::jsonb,
            '[{"file":"Kelas 950-959.pdf","page":1,"raw_title":"950 Sejarah Asia"}]'::jsonb,
            1,
            'karya komprehensif tentang sejarah Asia modern masuk ke kelas ini
Jangan digunakan untuk sejarah Asia Selatan; kelaskan di 954
Jangan digunakan untuk sejarah Asia Tengah; kelaskan di 958
Jangan digunakan untuk sejarah Asia Tenggara; kelaskan di 959'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '960'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '960',
            'Sejarah Afrika',
            NULL,
            '960 Sejarah Afrika',
            2,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '900' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Afrika"},{"type":"note","text":"karya komprehensif tentang sejarah Afrika modern masuk ke kelas ini."},{"type":"exclusion_note","text":"Jangan digunakan untuk sejarah Afrika Utara; kelaskan di 961."},{"type":"exclusion_note","text":"Jangan digunakan untuk sejarah Afrika Barat; kelaskan di 966."},{"type":"exclusion_note","text":"Jangan digunakan untuk sejarah Afrika Tengah; kelaskan di 967."},{"type":"exclusion_note","text":"Jangan digunakan untuk sejarah Afrika Timur; kelaskan di 967.6."},{"type":"exclusion_note","text":"Jangan digunakan untuk sejarah Afrika Selatan; kelaskan di 968."}]'::jsonb,
            '[{"file":"Kelas 960-969.pdf","page":1,"raw_title":"960 Sejarah Afrika"}]'::jsonb,
            1,
            'karya komprehensif tentang sejarah Afrika modern masuk ke kelas ini.
Jangan digunakan untuk sejarah Afrika Utara; kelaskan di 961.
Jangan digunakan untuk sejarah Afrika Barat; kelaskan di 966.
Jangan digunakan untuk sejarah Afrika Tengah; kelaskan di 967.
Jangan digunakan untuk sejarah Afrika Timur; kelaskan di 967.6.
Jangan digunakan untuk sejarah Afrika Selatan; kelaskan di 968.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '970'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '970',
            'Sejarah Amerika Utara',
            NULL,
            '970 Sejarah Amerika Utara',
            2,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '900' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Amerika Utara"},{"type":"note","text":"karya komprehensif tentang sejarah Amerika Utara masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 970-979.pdf","page":1,"raw_title":"970 Sejarah Amerika Utara"}]'::jsonb,
            1,
            'karya komprehensif tentang sejarah Amerika Utara masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '980'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '980',
            'Sejarah Amerika Selatan',
            NULL,
            '980 Sejarah Amerika Selatan',
            2,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '900' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Amerika Selatan"},{"type":"note","text":"Karya komprehensif tentang Amerika Selatan masuk ke kelas ini. Karya komprehensif tentang sejarah Amerika Latin masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 980-989.pdf","page":1,"raw_title":"980 Sejarah Amerika Selatan"}]'::jsonb,
            1,
            'Karya komprehensif tentang Amerika Selatan masuk ke kelas ini. Karya komprehensif tentang sejarah Amerika Latin masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '990'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '990',
            'Sejarah Australasia, Kepulauan Pasifik, Kepulauan Atlantik, Kepulauan Arktik, Kepulauan Antarktika, Dunia',
            NULL,
            '990 Sejarah Australasia, Kepulauan Pasifik, Kepulauan Atlantik, Kepulauan Arktik, Kepulauan Antarktika, Dunia',
            2,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '900' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Dunia Extraterrestrial"},{"type":"note","text":"Extraterrestrial"},{"type":"note","text":"Sejarah Australasia, Kepulauan Pasifik, Kepulauan Atlantik, Kepulauan Arktik, Kepulauan Antarktika, dunia Extraterrestrial atau sejarah"},{"type":"note","text":"Australasia saja atau sejarah Kepulauan Pasifik saja masuk ke kelas ini."},{"type":"exclusion_note","text":"Jangan digunakan untuk sejarah dunia extraterrestrial saja; kelaskan di nomor 999."}]'::jsonb,
            '[{"file":"Kelas 990-999.pdf","page":1,"raw_title":"990 Sejarah Australasia, Kepulauan Pasifik, Kepulauan Atlantik, Kepulauan Arktik, Kepulauan Antarktika, Dunia"}]'::jsonb,
            1,
            'Extraterrestrial
Sejarah Australasia, Kepulauan Pasifik, Kepulauan Atlantik, Kepulauan Arktik, Kepulauan Antarktika, dunia Extraterrestrial atau sejarah
Australasia saja atau sejarah Kepulauan Pasifik saja masuk ke kelas ini.
Jangan digunakan untuk sejarah dunia extraterrestrial saja; kelaskan di nomor 999.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '902.5'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '902.5',
            'Direktori Sejarah',
            NULL,
            '902.5 Direktori Sejarah',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '902' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Sejarah, Sejarah Umum Kejadian"}]'::jsonb,
            '[{"file":"Kelas 900-909.pdf","page":1,"raw_title":"902.5 Direktori Sejarah"}]'::jsonb,
            1,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '907.2'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '907.2',
            'Riset Penelitian Sejarah, Historiografi',
            NULL,
            '907.2 Riset Penelitian Sejarah, Historiografi',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '907' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Sejarah, Sejarah Umum Kejadian"},{"type":"exclusion_note","text":"Jangan digunakan untuk riset penelitian sejarah dunia kuno; kelaskan di 930.072 ."},{"type":"exclusion_note","text":"Jangan digunakan untuk riset penelitian dunia modern di lokasi tertentu; kelaskan di 940.072 - 990.072 ."},{"type":"note","text":"Sejarah Dunia, Peradaban"}]'::jsonb,
            '[{"file":"Kelas 900-909.pdf","page":2,"raw_title":"907.2 Riset Penelitian Sejarah, Historiografi"}]'::jsonb,
            2,
            'Jangan digunakan untuk riset penelitian sejarah dunia kuno; kelaskan di 930.072 .
Jangan digunakan untuk riset penelitian dunia modern di lokasi tertentu; kelaskan di 940.072 - 990.072 .
Sejarah Dunia, Peradaban'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '909.1'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '909.1',
            'Sejarah Dunia Abad 6 - Abad 12, Tahun 500 - 1199',
            NULL,
            '909.1 Sejarah Dunia Abad 6 - Abad 12, Tahun 500 - 1199',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '909' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Sejarah, Sejarah Umum Kejadian"}]'::jsonb,
            '[{"file":"Kelas 900-909.pdf","page":3,"raw_title":"909.1 Sejarah Dunia Abad 6 - Abad 12, Tahun 500 - 1199"}]'::jsonb,
            3,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '909.2'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '909.2',
            'Sejarah Dunia Abad 13, Tahun 1200 - 1299',
            NULL,
            '909.2 Sejarah Dunia Abad 13, Tahun 1200 - 1299',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '909' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Sejarah, Sejarah Umum Kejadian"}]'::jsonb,
            '[{"file":"Kelas 900-909.pdf","page":3,"raw_title":"909.2 Sejarah Dunia Abad 13, Tahun 1200 - 1299"}]'::jsonb,
            3,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '909.3'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '909.3',
            'Sejarah Dunia Abad 14, Tahun 1300 - 1399',
            NULL,
            '909.3 Sejarah Dunia Abad 14, Tahun 1300 - 1399',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '909' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Sejarah, Sejarah Umum Kejadian"}]'::jsonb,
            '[{"file":"Kelas 900-909.pdf","page":3,"raw_title":"909.3 Sejarah Dunia Abad 14, Tahun 1300 - 1399"}]'::jsonb,
            3,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '909.4'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '909.4',
            'Sejarah Dunia Abad 15, Tahun 1400 - 1499',
            NULL,
            '909.4 Sejarah Dunia Abad 15, Tahun 1400 - 1499',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '909' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Sejarah, Sejarah Umum Kejadian"}]'::jsonb,
            '[{"file":"Kelas 900-909.pdf","page":3,"raw_title":"909.4 Sejarah Dunia Abad 15, Tahun 1400 - 1499"}]'::jsonb,
            3,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '909.5'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '909.5',
            'Sejarah Dunia Abad 16, Tahun 1500 - 1599',
            NULL,
            '909.5 Sejarah Dunia Abad 16, Tahun 1500 - 1599',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '909' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Sejarah, Sejarah Umum Kejadian"}]'::jsonb,
            '[{"file":"Kelas 900-909.pdf","page":4,"raw_title":"909.5 Sejarah Dunia Abad 16, Tahun 1500 - 1599"}]'::jsonb,
            4,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '909.6'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '909.6',
            'Sejarah Dunia Abad 17, Tahun 1600 - 1699',
            NULL,
            '909.6 Sejarah Dunia Abad 17, Tahun 1600 - 1699',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '909' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Sejarah, Sejarah Umum Kejadian"}]'::jsonb,
            '[{"file":"Kelas 900-909.pdf","page":4,"raw_title":"909.6 Sejarah Dunia Abad 17, Tahun 1600 - 1699"}]'::jsonb,
            4,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '909.07'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '909.07',
            'Sejarah Dunia pada Abad Pertengahan, Sejarah Tahun 500 - 1500',
            NULL,
            '909.07 Sejarah Dunia pada Abad Pertengahan, Sejarah Tahun 500 - 1500',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '909' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Sejarah, Sejarah Umum Kejadian"},{"type":"note","text":"Karya komprehensif tentang Abad Pertengahan masuk ke kelas ini."},{"type":"note","text":"Sejarah umum dunia pada Abad Pertengahan masuk ke kelas ini."},{"type":"note","text":"Begitu juga karya komprehensif tentang Perang Salib, sejarah umum Perang Salib."}]'::jsonb,
            '[{"file":"Kelas 900-909.pdf","page":3,"raw_title":"909.07 Sejarah Dunia pada Abad Pertengahan, Sejarah Tahun 500 - 1500"}]'::jsonb,
            3,
            'Karya komprehensif tentang Abad Pertengahan masuk ke kelas ini.
Sejarah umum dunia pada Abad Pertengahan masuk ke kelas ini.
Begitu juga karya komprehensif tentang Perang Salib, sejarah umum Perang Salib.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '909.7'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '909.7',
            'Sejarah Dunia Abad 18, Tahun 1700 - 1799',
            NULL,
            '909.7 Sejarah Dunia Abad 18, Tahun 1700 - 1799',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '909' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Sejarah, Sejarah Umum Kejadian"}]'::jsonb,
            '[{"file":"Kelas 900-909.pdf","page":4,"raw_title":"909.7 Sejarah Dunia Abad 18, Tahun 1700 - 1799"}]'::jsonb,
            4,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '909.08'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '909.08',
            'Sejarah Dunia Modern, Sejarah mulai Tahun 1500',
            NULL,
            '909.08 Sejarah Dunia Modern, Sejarah mulai Tahun 1500',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '909' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Sejarah, Sejarah Umum Kejadian"},{"type":"note","text":"Sejarah umum dunia modern masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 900-909.pdf","page":3,"raw_title":"909.08 Sejarah Dunia Modern, Sejarah mulai Tahun 1500"}]'::jsonb,
            3,
            'Sejarah umum dunia modern masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '909.041 - 909.049'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '909.041 - 909.049',
            'Sejarah Suku, Etnis, dan Ras',
            NULL,
            '909.041 - 909.049 Sejarah Suku, Etnis, dan Ras',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '909' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'number_range',
            'verified',
            'pending',
            TRUE,
            FALSE,
            '[{"type":"group_header","text":"Ilmu Sejarah, Sejarah Umum Kejadian"},{"type":"note","text":"Tambahkan pada nomor dasar 909.04 notasi 03 - 99 dari Tabel 5 ."},{"type":"example","text":"Contoh: sejarah bangsa Yahudi 909.04924 ; sejarah bangsa Cina Tionghoa 909.04951 ."},{"type":"note","text":"Tambahkan \"0\" dan notasi 3 - 9 dari Tabel 2 apabila melibatkan negara tertentu."},{"type":"example","text":"Contoh: sejarah Yahudi di Jerman 909.04924043 ; sejarah Cina Tionghoa di Indonesia 909.049510598 ."},{"type":"note","text":"Tambahkan pada nomor dasar 909.04 notasi dari Tabel 2 Perluasan Wilayah Indonesia untuk lokasi yang lebih rinci."},{"type":"example","text":"Contoh: sejarah orang Cina Tionghoa di Semarang 909.0495105982652 ."}]'::jsonb,
            '[{"file":"Kelas 900-909.pdf","page":2,"raw_title":"909.041 - 909.049 Sejarah Suku, Etnis, dan Ras"}]'::jsonb,
            2,
            'Tambahkan pada nomor dasar 909.04 notasi 03 - 99 dari Tabel 5 .
Contoh: sejarah bangsa Yahudi 909.04924 ; sejarah bangsa Cina Tionghoa 909.04951 .
Tambahkan "0" dan notasi 3 - 9 dari Tabel 2 apabila melibatkan negara tertentu.
Contoh: sejarah Yahudi di Jerman 909.04924043 ; sejarah Cina Tionghoa di Indonesia 909.049510598 .
Tambahkan pada nomor dasar 909.04 notasi dari Tabel 2 Perluasan Wilayah Indonesia untuk lokasi yang lebih rinci.
Contoh: sejarah orang Cina Tionghoa di Semarang 909.0495105982652 .'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '909.81'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '909.81',
            'Sejarah Dunia Abad 19, Tahun 1800 - 1899',
            NULL,
            '909.81 Sejarah Dunia Abad 19, Tahun 1800 - 1899',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '909' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Sejarah, Sejarah Umum Kejadian"},{"type":"note","text":"Sejarah umum Revolusi Industri masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 900-909.pdf","page":4,"raw_title":"909.81 Sejarah Dunia Abad 19, Tahun 1800 - 1899"}]'::jsonb,
            4,
            'Sejarah umum Revolusi Industri masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '909.82'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '909.82',
            'Sejarah Dunia Abad 20, Tahun 1900 - 1999',
            NULL,
            '909.82 Sejarah Dunia Abad 20, Tahun 1900 - 1999',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '909' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Sejarah, Sejarah Umum Kejadian"}]'::jsonb,
            '[{"file":"Kelas 900-909.pdf","page":4,"raw_title":"909.82 Sejarah Dunia Abad 20, Tahun 1900 - 1999"}]'::jsonb,
            4,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '909.83'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '909.83',
            'Sejarah Dunia Abad 21, Tahun 2000 - 2999',
            NULL,
            '909.83 Sejarah Dunia Abad 21, Tahun 2000 - 2999',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '909' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Sejarah, Sejarah Umum Kejadian"}]'::jsonb,
            '[{"file":"Kelas 900-909.pdf","page":4,"raw_title":"909.83 Sejarah Dunia Abad 21, Tahun 2000 - 2999"}]'::jsonb,
            4,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '909.049922'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '909.049922',
            'Sejarah Suku, Etnis, dan Ras di Indonesia',
            NULL,
            '909.049922 Sejarah Suku, Etnis, dan Ras di Indonesia',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '909' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Sejarah, Sejarah Umum Kejadian"},{"type":"note","text":"Nomor opsional: 909.041 sejarah suku, etnis, dan ras di Indonesia."},{"type":"note","text":"Berdasarkan instruksi Tabel 5 DDC Edisi 23 halaman 694 notasi -1 dapat digunakan untuk sejarah suku, etnis, dan ras tertentu"},{"type":"inclusion_note","text":"termasuk sejarah suku, etnis, dan ras Indonesia dan apabila notasi -1 digunakan untuk sejarah, etnis, dan ras Indonesia maka gunakan"},{"type":"note","text":"notasi -2 untuk sejarah, etnis, dan ras Amerika Utara."},{"type":"note","text":"Lebih direkomendasikan menggunakan 909.049922 untuk sejarah suku, etnis, dan ras di Indonesia."},{"type":"exclusion_note","text":"Jangan digunakan untuk sejarah indonesia; kelaskan di 959.8 ."}]'::jsonb,
            '[{"file":"Kelas 900-909.pdf","page":3,"raw_title":"909.049922 Sejarah Suku, Etnis, dan Ras di Indonesia"}]'::jsonb,
            3,
            'Nomor opsional: 909.041 sejarah suku, etnis, dan ras di Indonesia.
Berdasarkan instruksi Tabel 5 DDC Edisi 23 halaman 694 notasi -1 dapat digunakan untuk sejarah suku, etnis, dan ras tertentu
termasuk sejarah suku, etnis, dan ras Indonesia dan apabila notasi -1 digunakan untuk sejarah, etnis, dan ras Indonesia maka gunakan
notasi -2 untuk sejarah, etnis, dan ras Amerika Utara.
Lebih direkomendasikan menggunakan 909.049922 untuk sejarah suku, etnis, dan ras di Indonesia.
Jangan digunakan untuk sejarah indonesia; kelaskan di 959.8 .'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '910.01'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '910.01',
            'Filsafat dan Teori Geografi dan Perjalanan Wisata',
            NULL,
            '910.01 Filsafat dan Teori Geografi dan Perjalanan Wisata',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '910' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata"}]'::jsonb,
            '[{"file":"Kelas 910-919.pdf","page":1,"raw_title":"910.01 Filsafat dan Teori Geografi dan Perjalanan Wisata"}]'::jsonb,
            1,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '910.1'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '910.1',
            'Geografi dengan Topik Tertentu',
            NULL,
            '910.1 Geografi dengan Topik Tertentu',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '910' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata"},{"type":"note","text":"Nomor opsional: gunakan subjek masing-masing untuk geografi dengan topik tertentu."},{"type":"example","text":"Contoh: ekonomi geografi 330.91 - 330.99 ."},{"type":"note","text":"Tambahkan pada nomor dasar 910.1 notasi 001 - 899 ke dalam subjek utamanya masing-masing."},{"type":"example","text":"Contoh: geografi ekonomi 910.133 ; geografi kependidikan 910.137 ; geografi linguistik 910.141 ."},{"type":"note","text":"Tambahkan \"0\" dan notasi 1 - 9 dari Tabel 2 ."},{"type":"example","text":"Contoh: geografi ekonomi di Inggris 910.133041 ; geografi ekonomi di Indonesia 910.1330598 ."},{"type":"note","text":"Tambahkan pada nomor dasar 910.1 notasi dari Tabel 2 Perluasan Wilayah Indonesia untuk lokasi yang lebih rinci."},{"type":"example","text":"Contoh: geografi ekonomi di Kota Surabaya 910.13305982861 , geografi kependidikan di Kabupaten Magetan 910.13705982835 ."},{"type":"note","text":"Subdivisi Standar dari Geografi dan Perjalanan Wisata"}]'::jsonb,
            '[{"file":"Kelas 910-919.pdf","page":1,"raw_title":"910.1 Geografi dengan Topik Tertentu"}]'::jsonb,
            1,
            'Nomor opsional: gunakan subjek masing-masing untuk geografi dengan topik tertentu.
Contoh: ekonomi geografi 330.91 - 330.99 .
Tambahkan pada nomor dasar 910.1 notasi 001 - 899 ke dalam subjek utamanya masing-masing.
Contoh: geografi ekonomi 910.133 ; geografi kependidikan 910.137 ; geografi linguistik 910.141 .
Tambahkan "0" dan notasi 1 - 9 dari Tabel 2 .
Contoh: geografi ekonomi di Inggris 910.133041 ; geografi ekonomi di Indonesia 910.1330598 .
Tambahkan pada nomor dasar 910.1 notasi dari Tabel 2 Perluasan Wilayah Indonesia untuk lokasi yang lebih rinci.
Contoh: geografi ekonomi di Kota Surabaya 910.13305982861 , geografi kependidikan di Kabupaten Magetan 910.13705982835 .
Subdivisi Standar dari Geografi dan Perjalanan Wisata'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '910.02'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '910.02',
            'Bumi, Geografi Fisik',
            NULL,
            '910.02 Bumi, Geografi Fisik',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '910' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata"},{"type":"exclusion_note","text":"Jangan digunakan untuk bumi pada masa prasejarah; kelaskan di 913.02 ."}]'::jsonb,
            '[{"file":"Kelas 910-919.pdf","page":1,"raw_title":"910.02 Bumi, Geografi Fisik"}]'::jsonb,
            1,
            'Jangan digunakan untuk bumi pada masa prasejarah; kelaskan di 913.02 .'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '910.2'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '910.2',
            'Aneka Ragam tentang Perjalanan, Aneka Ragam tentang Traveling',
            NULL,
            '910.2 Aneka Ragam tentang Perjalanan, Aneka Ragam tentang Traveling',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '910' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata"},{"type":"note","text":"Panduan perjalanan, buku panduan wisata masuk ke kelas ini."},{"type":"note","text":"Begitu juga travel warning."}]'::jsonb,
            '[{"file":"Kelas 910-919.pdf","page":2,"raw_title":"910.2 Aneka Ragam tentang Perjalanan, Aneka Ragam tentang Traveling"}]'::jsonb,
            2,
            'Panduan perjalanan, buku panduan wisata masuk ke kelas ini.
Begitu juga travel warning.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '910.3'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '910.3',
            'Kamus Geografi, Ensiklopedia Geografi, Konkordans Geografi, Gazetir',
            NULL,
            '910.3 Kamus Geografi, Ensiklopedia Geografi, Konkordans Geografi, Gazetir',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '910' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata"},{"type":"note","text":"Gazetteer: kamus khusus tentang ilmu bumi dan geografi."},{"type":"note","text":"Kamus travel, ensiklopedia travel, konkordans travel, kamus perjalanan, ensiklopedia perjalanan, konkordans perjalanan, kamus"},{"type":"note","text":"pariwisata, ensiklopedia pariwisata, konkordans pariwisata, kamus wisata, ensiklopedia wisata, konkordans wisata masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 910-919.pdf","page":2,"raw_title":"910.3 Kamus Geografi, Ensiklopedia Geografi, Konkordans Geografi, Gazetir"}]'::jsonb,
            2,
            'Gazetteer: kamus khusus tentang ilmu bumi dan geografi.
Kamus travel, ensiklopedia travel, konkordans travel, kamus perjalanan, ensiklopedia perjalanan, konkordans perjalanan, kamus
pariwisata, ensiklopedia pariwisata, konkordans pariwisata, kamus wisata, ensiklopedia wisata, konkordans wisata masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '910.4'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '910.4',
            'Akun Perjalanan',
            NULL,
            '910.4 Akun Perjalanan',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '910' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata"}]'::jsonb,
            '[{"file":"Kelas 910-919.pdf","page":2,"raw_title":"910.4 Akun Perjalanan"}]'::jsonb,
            2,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '910.5'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '910.5',
            'Terbitan Berseri Geografi, Terbitan Berkala Geografi',
            NULL,
            '910.5 Terbitan Berseri Geografi, Terbitan Berkala Geografi',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '910' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata"},{"type":"note","text":"Majalah geografi, jurnal geografi, buletin geografi masuk ke kelas ini."},{"type":"note","text":"Begitu juga majalah travel, jurnal travel, buletin travel, majalah perjalanan, jurnal perjalanan, buletin perjalanan, majalah pariwisata,"},{"type":"note","text":"jurnal pariwisata, buletin pariwisata, majalah wisata, jurnal wisata, buletin wisata."}]'::jsonb,
            '[{"file":"Kelas 910-919.pdf","page":3,"raw_title":"910.5 Terbitan Berseri Geografi, Terbitan Berkala Geografi"}]'::jsonb,
            3,
            'Majalah geografi, jurnal geografi, buletin geografi masuk ke kelas ini.
Begitu juga majalah travel, jurnal travel, buletin travel, majalah perjalanan, jurnal perjalanan, buletin perjalanan, majalah pariwisata,
jurnal pariwisata, buletin pariwisata, majalah wisata, jurnal wisata, buletin wisata.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '910.6'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '910.6',
            'Organisasi dan Manajemen Geografi',
            NULL,
            '910.6 Organisasi dan Manajemen Geografi',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '910' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata"},{"type":"note","text":"Organisasi dan manajemen periwisata masuk ke kelas ini."},{"type":"note","text":"Begitu juga biro perjalanan, agen travel."}]'::jsonb,
            '[{"file":"Kelas 910-919.pdf","page":3,"raw_title":"910.6 Organisasi dan Manajemen Geografi"}]'::jsonb,
            3,
            'Organisasi dan manajemen periwisata masuk ke kelas ini.
Begitu juga biro perjalanan, agen travel.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '910.7'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '910.7',
            'Pendidikan Geografi, Pelatihan Geografi',
            NULL,
            '910.7 Pendidikan Geografi, Pelatihan Geografi',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '910' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata"},{"type":"note","text":"Pendidikan pariwisata, pelatihan pariwisata masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 910-919.pdf","page":3,"raw_title":"910.7 Pendidikan Geografi, Pelatihan Geografi"}]'::jsonb,
            3,
            'Pendidikan pariwisata, pelatihan pariwisata masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '910.9'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '910.9',
            'Sejarah Geografi',
            NULL,
            '910.9 Sejarah Geografi',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '910' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata"},{"type":"note","text":"Penjelajahan dan penemuan, eksplorasi masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 910-919.pdf","page":3,"raw_title":"910.9 Sejarah Geografi"}]'::jsonb,
            3,
            'Penjelajahan dan penemuan, eksplorasi masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '910.93 - 910.99'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '910.93 - 910.99',
            'Penjelajahan dan Eksplorasi oleh Negara Tertentu',
            NULL,
            '910.93 - 910.99 Penjelajahan dan Eksplorasi oleh Negara Tertentu',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '910' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'number_range',
            'verified',
            'pending',
            TRUE,
            FALSE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata"},{"type":"note","text":"Tambahkan pada nomor dasar 910.9 notasi 3 - 9 dari Tabel 2 ."},{"type":"example","text":"Contoh: penjelajahan dan eksplorasi yang dilakukan oleh negara Inggris 910.941 ."}]'::jsonb,
            '[{"file":"Kelas 910-919.pdf","page":4,"raw_title":"910.93 - 910.99 Penjelajahan dan Eksplorasi oleh Negara Tertentu"}]'::jsonb,
            4,
            'Tambahkan pada nomor dasar 910.9 notasi 3 - 9 dari Tabel 2 .
Contoh: penjelajahan dan eksplorasi yang dilakukan oleh negara Inggris 910.941 .'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '911'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '911',
            'Geografi Historis, Atlas Sejarah',
            NULL,
            '911 Geografi Historis, Atlas Sejarah',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '910' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata"},{"type":"exclusion_note","text":"Jangan digunakan untuk atlas; kelaskan di 912 ."}]'::jsonb,
            '[{"file":"Kelas 910-919.pdf","page":4,"raw_title":"911 Geografi Historis, Atlas Sejarah"}]'::jsonb,
            4,
            'Jangan digunakan untuk atlas; kelaskan di 912 .'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912',
            'Representasi Grafis Permukaan Bumi, Atlas, Peta',
            NULL,
            '912 Representasi Grafis Permukaan Bumi, Atlas, Peta',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '910' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata"},{"type":"note","text":"Bola dunia, atlas dunia, peta dunia masuk ke kelas ini."},{"type":"note","text":"Begitu juga peta jalan."}]'::jsonb,
            '[{"file":"Kelas 910-919.pdf","page":5,"raw_title":"912 Representasi Grafis Permukaan Bumi, Atlas, Peta"}]'::jsonb,
            5,
            'Bola dunia, atlas dunia, peta dunia masuk ke kelas ini.
Begitu juga peta jalan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '913'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '913',
            'Geografi Dunia Kuno',
            NULL,
            '913 Geografi Dunia Kuno',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '910' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata"},{"type":"note","text":"Karya komprehensif tentang geografi dan perjalanan wisata di dunia kuno dan dunia modern masuk ke kelas ini."},{"type":"note","text":"Begitu juga situs dan bangunan bersejarah di dunia."},{"type":"exclusion_note","text":"Jangan digunakan untuk situs dan bangunan bersejarah di lokasi tertentu; kelaskan di 914 - 919.9 ."},{"type":"exclusion_note","text":"Jangan digunakan untuk geografi lokasi tertentu di dunia modern; kelaskan di 914 - 919.9 ."}]'::jsonb,
            '[{"file":"Kelas 910-919.pdf","page":6,"raw_title":"913 Geografi Dunia Kuno"}]'::jsonb,
            6,
            'Karya komprehensif tentang geografi dan perjalanan wisata di dunia kuno dan dunia modern masuk ke kelas ini.
Begitu juga situs dan bangunan bersejarah di dunia.
Jangan digunakan untuk situs dan bangunan bersejarah di lokasi tertentu; kelaskan di 914 - 919.9 .
Jangan digunakan untuk geografi lokasi tertentu di dunia modern; kelaskan di 914 - 919.9 .'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '914'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '914',
            'Geografi Eropa',
            NULL,
            '914 Geografi Eropa',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '910' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata"},{"type":"note","text":"Situs dan bangunan bersejarah di Eropa masuk ke kelas ini."},{"type":"note","text":"Tambahkan pada nomor dasar 91 notasi 4 - 49 dari Tabel 2 ."},{"type":"example","text":"Contoh: geografi Inggris 914.2 (bukan 914.42), geografi Prancis 914.4 (bukan 914.44), geografi Belanda 914.92 (bukan 914.492), dan"},{"type":"note","text":"lain-lain."}]'::jsonb,
            '[{"file":"Kelas 910-919.pdf","page":6,"raw_title":"914 Geografi Eropa"}]'::jsonb,
            6,
            'Situs dan bangunan bersejarah di Eropa masuk ke kelas ini.
Tambahkan pada nomor dasar 91 notasi 4 - 49 dari Tabel 2 .
Contoh: geografi Inggris 914.2 (bukan 914.42), geografi Prancis 914.4 (bukan 914.44), geografi Belanda 914.92 (bukan 914.492), dan
lain-lain.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915',
            'Geografi Asia',
            NULL,
            '915 Geografi Asia',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '910' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata"},{"type":"note","text":"Situs dan bangunan bersejarah di Asia masuk ke kelas ini."},{"type":"note","text":"Tambahkan pada nomor dasar 91 notasi 5 - 59 dari Tabel 2 ."},{"type":"example","text":"Contoh: geografi Cina 915.1 (bukan 915.51), geografi Jepang 915.2 (bukan 915.52), geografi Saudi Arabia 915.38 (bukan 915.538),"},{"type":"note","text":"geografi Malaysia 915.951 (bukan 915.5951), dan lain-lain."}]'::jsonb,
            '[{"file":"Kelas 910-919.pdf","page":7,"raw_title":"915 Geografi Asia"}]'::jsonb,
            7,
            'Situs dan bangunan bersejarah di Asia masuk ke kelas ini.
Tambahkan pada nomor dasar 91 notasi 5 - 59 dari Tabel 2 .
Contoh: geografi Cina 915.1 (bukan 915.51), geografi Jepang 915.2 (bukan 915.52), geografi Saudi Arabia 915.38 (bukan 915.538),
geografi Malaysia 915.951 (bukan 915.5951), dan lain-lain.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '916'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '916',
            'Geografi Afrika',
            NULL,
            '916 Geografi Afrika',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '910' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata"},{"type":"note","text":"Situs dan bangunan bersejarah di Afrika masuk ke kelas ini."},{"type":"note","text":"Tambahkan pada nomor dasar 91 notasi 6 - 69 dari Tabel 2 ."},{"type":"example","text":"Contoh: geografi Mesir 916.2 (bukan 916.61), geografi Republik Afrika Selatan 916.82 (bukan 916.682), dan lain-lain."}]'::jsonb,
            '[{"file":"Kelas 910-919.pdf","page":8,"raw_title":"916 Geografi Afrika"}]'::jsonb,
            8,
            'Situs dan bangunan bersejarah di Afrika masuk ke kelas ini.
Tambahkan pada nomor dasar 91 notasi 6 - 69 dari Tabel 2 .
Contoh: geografi Mesir 916.2 (bukan 916.61), geografi Republik Afrika Selatan 916.82 (bukan 916.682), dan lain-lain.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '917'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '917',
            'Geografi Amerika Utara',
            NULL,
            '917 Geografi Amerika Utara',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '910' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata"},{"type":"note","text":"Situs dan bangunan bersejarah di Amerika Utara masuk ke kelas ini."},{"type":"note","text":"Tambahkan pada nomor dasar 91 notasi 7 - 79 dari Tabel 2 ."},{"type":"example","text":"Contoh: geografi Kanada 917.1 (bukan 917.71), geografi Meksiko 917.2 (bukan 917.72), geografi Amerika Serikat 917.3 (bukan"},{"type":"note","text":"917.73), dan lain-lain."}]'::jsonb,
            '[{"file":"Kelas 910-919.pdf","page":8,"raw_title":"917 Geografi Amerika Utara"}]'::jsonb,
            8,
            'Situs dan bangunan bersejarah di Amerika Utara masuk ke kelas ini.
Tambahkan pada nomor dasar 91 notasi 7 - 79 dari Tabel 2 .
Contoh: geografi Kanada 917.1 (bukan 917.71), geografi Meksiko 917.2 (bukan 917.72), geografi Amerika Serikat 917.3 (bukan
917.73), dan lain-lain.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '918'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '918',
            'Geografi Amerika Selatan',
            NULL,
            '918 Geografi Amerika Selatan',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '910' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata"},{"type":"note","text":"Situs dan bangunan bersejarah di Amerika Selatan masuk ke kelas ini."},{"type":"note","text":"Tambahkan pada nomor dasar 91 notasi 8 - 89 dari Tabel 2 ."},{"type":"example","text":"Contoh: geografi Brazil 918.1 (bukan 918.81), geografi Argentina 918.2 (bukan 918.82), dan lain-lain."}]'::jsonb,
            '[{"file":"Kelas 910-919.pdf","page":9,"raw_title":"918 Geografi Amerika Selatan"}]'::jsonb,
            9,
            'Situs dan bangunan bersejarah di Amerika Selatan masuk ke kelas ini.
Tambahkan pada nomor dasar 91 notasi 8 - 89 dari Tabel 2 .
Contoh: geografi Brazil 918.1 (bukan 918.81), geografi Argentina 918.2 (bukan 918.82), dan lain-lain.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '919'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '919',
            'Geografi dan Perjalanan Wisata di Australasia, Geografi dan Perjalanan Wisata di Kepulauan Pasifik, Geografi dan',
            NULL,
            '919 Geografi dan Perjalanan Wisata di Australasia, Geografi dan Perjalanan Wisata di Kepulauan Pasifik, Geografi dan',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '910' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata"},{"type":"note","text":"Perjalanan Wisata di Kepulauan Atlantik, Geografi dan Perjalanan Wisata di Kepulauan Arktik, Geografi dan Perjalanan Wisata"},{"type":"note","text":"di Kepulauan Antarktika"},{"type":"note","text":"Situs dan bangunan bersejarah di Australia dan bagian dunia lainnya masuk ke kelas ini."},{"type":"note","text":"Tambahkan pada nomor dasar 91 notasi 9 - 989 dari Tabel 2 ."},{"type":"example","text":"Contoh: geografi Arktik/geografi Kutub Utara 919.1632 , geografi Antarktika/geografi Kutub Selatan 919.89 (bukan 919.989)."},{"type":"example","text":"Contoh: geografi New Zealand 919.3 (bukan 919.93), geografi Australia 919.4 (bukan 919.94), geografi Hawaii 919.69 (bukan 919.969),"},{"type":"note","text":"dan lain-lain."},{"type":"note","text":"Tambahkan pada nomor dasar 91 notasi 9 - 989 dari Tabel 2 dan tambahkan dengan notasi -04 untuk perjalanan dan pariwisata."},{"type":"note","text":"Cotoh: perjalanan ke Arktik/perjalanan ke Kutub Utara 919.163204 , perjalanan ke Antarktika/perjalanan ke Kutub Selatan 919.8904"},{"type":"note","text":"(bukan 919.98904)."},{"type":"example","text":"Contoh: pariwisata New Zealand 919.304 , pariwisata Australia 919.404 , pariwisata Hawaii 919.6904 , dan lain-lain."},{"type":"note","text":"Geografi dan Perjalanan Wisata ke Dunia Extraterrestrial"}]'::jsonb,
            '[{"file":"Kelas 910-919.pdf","page":10,"raw_title":"919 Geografi dan Perjalanan Wisata di Australasia, Geografi dan Perjalanan Wisata di Kepulauan Pasifik, Geografi dan"}]'::jsonb,
            10,
            'Perjalanan Wisata di Kepulauan Atlantik, Geografi dan Perjalanan Wisata di Kepulauan Arktik, Geografi dan Perjalanan Wisata
di Kepulauan Antarktika
Situs dan bangunan bersejarah di Australia dan bagian dunia lainnya masuk ke kelas ini.
Tambahkan pada nomor dasar 91 notasi 9 - 989 dari Tabel 2 .
Contoh: geografi Arktik/geografi Kutub Utara 919.1632 , geografi Antarktika/geografi Kutub Selatan 919.89 (bukan 919.989).
Contoh: geografi New Zealand 919.3 (bukan 919.93), geografi Australia 919.4 (bukan 919.94), geografi Hawaii 919.69 (bukan 919.969),
dan lain-lain.
Tambahkan pada nomor dasar 91 notasi 9 - 989 dari Tabel 2 dan tambahkan dengan notasi -04 untuk perjalanan dan pariwisata.
Cotoh: perjalanan ke Arktik/perjalanan ke Kutub Utara 919.163204 , perjalanan ke Antarktika/perjalanan ke Kutub Selatan 919.8904
(bukan 919.98904).
Contoh: pariwisata New Zealand 919.304 , pariwisata Australia 919.404 , pariwisata Hawaii 919.6904 , dan lain-lain.
Geografi dan Perjalanan Wisata ke Dunia Extraterrestrial'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '920.001'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '920.001',
            'Filsafat dan Teori Biografi',
            NULL,
            '920.001 Filsafat dan Teori Biografi',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '920' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Biografi, Genealogi, Tanda Kehormatan"}]'::jsonb,
            '[{"file":"Kelas 920-929.pdf","page":1,"raw_title":"920.001 Filsafat dan Teori Biografi"}]'::jsonb,
            1,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '920.1'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '920.1',
            'Bibliografer, Biografi Ahli Bibliografi',
            NULL,
            '920.1 Bibliografer, Biografi Ahli Bibliografi',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '920' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Biografi, Genealogi, Tanda Kehormatan"},{"type":"note","text":"Nomor opsional: 010.92 ahli bibliografi, bibliografer."}]'::jsonb,
            '[{"file":"Kelas 920-929.pdf","page":3,"raw_title":"920.1 Bibliografer, Biografi Ahli Bibliografi"}]'::jsonb,
            3,
            'Nomor opsional: 010.92 ahli bibliografi, bibliografer.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '920.001 - 920.009'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '920.001 - 920.009',
            'Subdivisi Standar dari Biografi',
            NULL,
            '920.001 - 920.009 Subdivisi Standar dari Biografi',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '920' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'number_range',
            'verified',
            'pending',
            TRUE,
            FALSE,
            '[{"type":"group_header","text":"Biografi, Genealogi, Tanda Kehormatan"}]'::jsonb,
            '[{"file":"Kelas 920-929.pdf","page":1,"raw_title":"920.001 - 920.009 Subdivisi Standar dari Biografi"}]'::jsonb,
            1,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '920.02'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '920.02',
            'Koleksi Umum Biografi',
            NULL,
            '920.02 Koleksi Umum Biografi',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '920' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Biografi, Genealogi, Tanda Kehormatan"},{"type":"note","text":"Koleksi umum biografi tidak terbatas waktu, tempat, kelompok dan tidak berkaitan dengan subjek tertentu."}]'::jsonb,
            '[{"file":"Kelas 920-929.pdf","page":2,"raw_title":"920.02 Koleksi Umum Biografi"}]'::jsonb,
            2,
            'Koleksi umum biografi tidak terbatas waktu, tempat, kelompok dan tidak berkaitan dengan subjek tertentu.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '920.2'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '920.2',
            'Biografi Pustakawan dan Kolektor Buku',
            NULL,
            '920.2 Biografi Pustakawan dan Kolektor Buku',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '920' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Biografi, Genealogi, Tanda Kehormatan"},{"type":"note","text":"Nomor opsional: 020.92 pustakawan, kolektor buku, arsiparis."},{"type":"note","text":"Biografi arsiparis masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 920-929.pdf","page":3,"raw_title":"920.2 Biografi Pustakawan dan Kolektor Buku"}]'::jsonb,
            3,
            'Nomor opsional: 020.92 pustakawan, kolektor buku, arsiparis.
Biografi arsiparis masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '920.003'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '920.003',
            'Kamus Biografi, Ensiklopedia Biografi, Konkordans Biografi',
            NULL,
            '920.003 Kamus Biografi, Ensiklopedia Biografi, Konkordans Biografi',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '920' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Biografi, Genealogi, Tanda Kehormatan"}]'::jsonb,
            '[{"file":"Kelas 920-929.pdf","page":1,"raw_title":"920.003 Kamus Biografi, Ensiklopedia Biografi, Konkordans Biografi"}]'::jsonb,
            1,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '920.3'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '920.3',
            'Biografi Penyusun Ensiklopedia',
            NULL,
            '920.3 Biografi Penyusun Ensiklopedia',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '920' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Biografi, Genealogi, Tanda Kehormatan"}]'::jsonb,
            '[{"file":"Kelas 920-929.pdf","page":3,"raw_title":"920.3 Biografi Penyusun Ensiklopedia"}]'::jsonb,
            3,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '920.03 - 920.09'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '920.03 - 920.09',
            'Koleksi Umum Biografi Berdasarkan Lokasi Tertentu',
            NULL,
            '920.03 - 920.09 Koleksi Umum Biografi Berdasarkan Lokasi Tertentu',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '920' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'number_range',
            'verified',
            'pending',
            TRUE,
            FALSE,
            '[{"type":"group_header","text":"Biografi, Genealogi, Tanda Kehormatan"},{"type":"note","text":"Koleksi umum biografi berdasarkan lokasi dan tempat tetapi tidak berkaitan dengan subjek tertentu."},{"type":"note","text":"Tambahkan pada nomor dasar 920.0 notasi 3 - 9 dari Tabel 2 ."},{"type":"example","text":"Contoh: biografi tokoh-tokoh dari Inggris 920.042 ."}]'::jsonb,
            '[{"file":"Kelas 920-929.pdf","page":3,"raw_title":"920.03 - 920.09 Koleksi Umum Biografi Berdasarkan Lokasi Tertentu"}]'::jsonb,
            3,
            'Koleksi umum biografi berdasarkan lokasi dan tempat tetapi tidak berkaitan dengan subjek tertentu.
Tambahkan pada nomor dasar 920.0 notasi 3 - 9 dari Tabel 2 .
Contoh: biografi tokoh-tokoh dari Inggris 920.042 .'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '920.4'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '920.4',
            'Biografi Penerbit Buku dan Biografi Penjual Buku',
            NULL,
            '920.4 Biografi Penerbit Buku dan Biografi Penjual Buku',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '920' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Biografi, Genealogi, Tanda Kehormatan"}]'::jsonb,
            '[{"file":"Kelas 920-929.pdf","page":3,"raw_title":"920.4 Biografi Penerbit Buku dan Biografi Penjual Buku"}]'::jsonb,
            3,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '920.005'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '920.005',
            'Terbitan Berseri Biografi, Terbitan Berkala Biografi',
            NULL,
            '920.005 Terbitan Berseri Biografi, Terbitan Berkala Biografi',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '920' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Biografi, Genealogi, Tanda Kehormatan"},{"type":"note","text":"Majalah biografi, jurnal biografi, buletin biografi masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 920-929.pdf","page":2,"raw_title":"920.005 Terbitan Berseri Biografi, Terbitan Berkala Biografi"}]'::jsonb,
            2,
            'Majalah biografi, jurnal biografi, buletin biografi masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '920.5'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '920.5',
            'Biografi Jurnalis, Biografi Wartawan, Biografi Penyiar Berita',
            NULL,
            '920.5 Biografi Jurnalis, Biografi Wartawan, Biografi Penyiar Berita',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '920' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Biografi, Genealogi, Tanda Kehormatan"},{"type":"note","text":"Nomor opsional: 070.92 jurnalis, wartawan, penyiar berita, penyiar radio, penyiar televisi."},{"type":"note","text":"Biografi penyiar radio, biografi penyiar televisi masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 920-929.pdf","page":4,"raw_title":"920.5 Biografi Jurnalis, Biografi Wartawan, Biografi Penyiar Berita"}]'::jsonb,
            4,
            'Nomor opsional: 070.92 jurnalis, wartawan, penyiar berita, penyiar radio, penyiar televisi.
Biografi penyiar radio, biografi penyiar televisi masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '920.009'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '920.009',
            'Sejarah Biografi',
            NULL,
            '920.009 Sejarah Biografi',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '920' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Biografi, Genealogi, Tanda Kehormatan"}]'::jsonb,
            '[{"file":"Kelas 920-929.pdf","page":2,"raw_title":"920.009 Sejarah Biografi"}]'::jsonb,
            2,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '920.9'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '920.9',
            'Biografi Orang-orang dengan Subjek Tertentu, Biografi Orang-orang dalam Bidang Tertentu',
            NULL,
            '920.9 Biografi Orang-orang dengan Subjek Tertentu, Biografi Orang-orang dalam Bidang Tertentu',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '920' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Biografi, Genealogi, Tanda Kehormatan"},{"type":"note","text":"Tambahkan pada nomor dasar 920.9 notasi 001 - 999."},{"type":"example","text":"Contoh: biografi ahli komputer 920.9004 , biografi programmer komputer 920.90051 ."},{"type":"note","text":"Biografi Filsuf dan Psikolog"}]'::jsonb,
            '[{"file":"Kelas 920-929.pdf","page":4,"raw_title":"920.9 Biografi Orang-orang dengan Subjek Tertentu, Biografi Orang-orang dalam Bidang Tertentu"}]'::jsonb,
            4,
            'Tambahkan pada nomor dasar 920.9 notasi 001 - 999.
Contoh: biografi ahli komputer 920.9004 , biografi programmer komputer 920.90051 .
Biografi Filsuf dan Psikolog'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '920.0025'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '920.0025',
            'Direktori Biografi',
            NULL,
            '920.0025 Direktori Biografi',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '920' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Biografi, Genealogi, Tanda Kehormatan"}]'::jsonb,
            '[{"file":"Kelas 920-929.pdf","page":1,"raw_title":"920.0025 Direktori Biografi"}]'::jsonb,
            1,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '920.71'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '920.71',
            'Biografi Tokoh Khusus Laki-laki, Biografi Tokoh Khusus Pria',
            NULL,
            '920.71 Biografi Tokoh Khusus Laki-laki, Biografi Tokoh Khusus Pria',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '920' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Biografi, Genealogi, Tanda Kehormatan"}]'::jsonb,
            '[{"file":"Kelas 920-929.pdf","page":4,"raw_title":"920.71 Biografi Tokoh Khusus Laki-laki, Biografi Tokoh Khusus Pria"}]'::jsonb,
            4,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '920.72'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '920.72',
            'Biografi Tokoh Khusus Perempuan, Biografi Tokoh Khusus Wanita',
            NULL,
            '920.72 Biografi Tokoh Khusus Perempuan, Biografi Tokoh Khusus Wanita',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '920' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Biografi, Genealogi, Tanda Kehormatan"}]'::jsonb,
            '[{"file":"Kelas 920-929.pdf","page":4,"raw_title":"920.72 Biografi Tokoh Khusus Perempuan, Biografi Tokoh Khusus Wanita"}]'::jsonb,
            4,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '920.83'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '920.83',
            'Biografi Anak, Biografi Remaja',
            NULL,
            '920.83 Biografi Anak, Biografi Remaja',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '920' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Biografi, Genealogi, Tanda Kehormatan"}]'::jsonb,
            '[{"file":"Kelas 920-929.pdf","page":4,"raw_title":"920.83 Biografi Anak, Biografi Remaja"}]'::jsonb,
            4,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '920.0598'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '920.0598',
            'Koleksi Biografi Tokoh-tokoh dari Indonesia',
            NULL,
            '920.0598 Koleksi Biografi Tokoh-tokoh dari Indonesia',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '920' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Biografi, Genealogi, Tanda Kehormatan"},{"type":"note","text":"Tambahkan pada nomor dasar 920.0 notasi dari Tabel 2 Perluasan Wilayah Indonesia untuk lokasi yang lebih rinci."},{"type":"example","text":"Contoh: biografi tokoh-tokoh dari Banda Aceh 920.05981112 ."},{"type":"note","text":"Biografi dengan Subjek Tertentu"}]'::jsonb,
            '[{"file":"Kelas 920-929.pdf","page":3,"raw_title":"920.0598 Koleksi Biografi Tokoh-tokoh dari Indonesia"}]'::jsonb,
            3,
            'Tambahkan pada nomor dasar 920.0 notasi dari Tabel 2 Perluasan Wilayah Indonesia untuk lokasi yang lebih rinci.
Contoh: biografi tokoh-tokoh dari Banda Aceh 920.05981112 .
Biografi dengan Subjek Tertentu'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '920.00901 - 920.00905'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '920.00901 - 920.00905',
            'Periode Sejarah Biografi',
            NULL,
            '920.00901 - 920.00905 Periode Sejarah Biografi',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '920' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'number_range',
            'verified',
            'pending',
            TRUE,
            FALSE,
            '[{"type":"group_header","text":"Biografi, Genealogi, Tanda Kehormatan"},{"type":"note","text":"Tambahkan pada nomor dasar 920.0090 dengan mengikuti angka 090 notasi 0901 - 0905 dari Tabel 1 ."},{"type":"example","text":"Contoh: biografi umum abad 19 920.009034 (bukan 920.009009034)."}]'::jsonb,
            '[{"file":"Kelas 920-929.pdf","page":2,"raw_title":"920.00901 - 920.00905 Periode Sejarah Biografi"}]'::jsonb,
            2,
            'Tambahkan pada nomor dasar 920.0090 dengan mengikuti angka 090 notasi 0901 - 0905 dari Tabel 1 .
Contoh: biografi umum abad 19 920.009034 (bukan 920.009009034).'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '920.00921 - 920.00929'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '920.00921 - 920.00929',
            'Biografi dari Kelompok Etnis Tertentu',
            NULL,
            '920.00921 - 920.00929 Biografi dari Kelompok Etnis Tertentu',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '920' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'number_range',
            'verified',
            'pending',
            TRUE,
            FALSE,
            '[{"type":"group_header","text":"Biografi, Genealogi, Tanda Kehormatan"},{"type":"note","text":"Tambahkan pada nomor dasar 920.0092 notasi 1 - 9 dari Tabel 5 ."},{"type":"example","text":"Contoh: biografi orang-orang Inggris 920.009221 , biografi orang-orang Tionghoa 921.0092951 ."}]'::jsonb,
            '[{"file":"Kelas 920-929.pdf","page":2,"raw_title":"920.00921 - 920.00929 Biografi dari Kelompok Etnis Tertentu"}]'::jsonb,
            2,
            'Tambahkan pada nomor dasar 920.0092 notasi 1 - 9 dari Tabel 5 .
Contoh: biografi orang-orang Inggris 920.009221 , biografi orang-orang Tionghoa 921.0092951 .'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '921'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '921',
            'Biografi Filsuf dan Psikolog',
            NULL,
            '921 Biografi Filsuf dan Psikolog',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '920' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Biografi, Genealogi, Tanda Kehormatan"},{"type":"note","text":"Nomor opsional: 180 - 190 filsuf secara individu masing-masing filsafat."},{"type":"note","text":"Nomor opsional: 150.92 psikolog, ahli psikologi, ahli ilmu jiwa."},{"type":"note","text":"Biografi filsuf saja atau biografi psikolog saja masuk ke kelas ini."},{"type":"note","text":"Begitu juga biografi motivator."}]'::jsonb,
            '[{"file":"Kelas 920-929.pdf","page":4,"raw_title":"921 Biografi Filsuf dan Psikolog"}]'::jsonb,
            4,
            'Nomor opsional: 180 - 190 filsuf secara individu masing-masing filsafat.
Nomor opsional: 150.92 psikolog, ahli psikologi, ahli ilmu jiwa.
Biografi filsuf saja atau biografi psikolog saja masuk ke kelas ini.
Begitu juga biografi motivator.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '922'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '922',
            'Biografi Tokoh Agama',
            NULL,
            '922 Biografi Tokoh Agama',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '920' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Biografi, Genealogi, Tanda Kehormatan"},{"type":"note","text":"Karya komprehensif tentang biografi tokoh agama Kristen masuk ke kelas ini."},{"type":"note","text":"Begitu juga biografi tokoh-tokoh lintas agama, biografi tokoh-tokoh dari berbagai agama."}]'::jsonb,
            '[{"file":"Kelas 920-929.pdf","page":5,"raw_title":"922 Biografi Tokoh Agama"}]'::jsonb,
            5,
            'Karya komprehensif tentang biografi tokoh agama Kristen masuk ke kelas ini.
Begitu juga biografi tokoh-tokoh lintas agama, biografi tokoh-tokoh dari berbagai agama.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '923'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '923',
            'Biografi Ahli Ilmu Sosial',
            NULL,
            '923 Biografi Ahli Ilmu Sosial',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '920' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Biografi, Genealogi, Tanda Kehormatan"},{"type":"note","text":"Nomor opsional: 300.92 ahli ilmu sosial."},{"type":"note","text":"Biografi ahli sosiologi, biografi sosiolog, biografi ahli antropologi, biografi antropolog, biografi ilmu budaya, biografi budayawan masuk ke"},{"type":"note","text":"kelas ini."}]'::jsonb,
            '[{"file":"Kelas 920-929.pdf","page":8,"raw_title":"923 Biografi Ahli Ilmu Sosial"}]'::jsonb,
            8,
            'Nomor opsional: 300.92 ahli ilmu sosial.
Biografi ahli sosiologi, biografi sosiolog, biografi ahli antropologi, biografi antropolog, biografi ilmu budaya, biografi budayawan masuk ke
kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '924'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '924',
            'Biografi Ahli Bahasa, Biografi Ahli Ilmu Bahasa',
            NULL,
            '924 Biografi Ahli Bahasa, Biografi Ahli Ilmu Bahasa',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '920' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Biografi, Genealogi, Tanda Kehormatan"},{"type":"note","text":"Nomor opsional: 409.2 ahli bahasa."},{"type":"note","text":"Biografi filologis, biografi leksikografer masuk ke kelas ini."},{"type":"note","text":"Tambahkan pada nomor dasar 924 notasi 1 - 9 dari Tabel 6 ."},{"type":"example","text":"Contoh: biografi ahli bahasa Mandarin 924.951 ."}]'::jsonb,
            '[{"file":"Kelas 920-929.pdf","page":13,"raw_title":"924 Biografi Ahli Bahasa, Biografi Ahli Ilmu Bahasa"}]'::jsonb,
            13,
            'Nomor opsional: 409.2 ahli bahasa.
Biografi filologis, biografi leksikografer masuk ke kelas ini.
Tambahkan pada nomor dasar 924 notasi 1 - 9 dari Tabel 6 .
Contoh: biografi ahli bahasa Mandarin 924.951 .'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '925'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '925',
            'Biografi Ahli Sains, Biografi Ilmuwan',
            NULL,
            '925 Biografi Ahli Sains, Biografi Ilmuwan',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '920' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Biografi, Genealogi, Tanda Kehormatan"},{"type":"note","text":"Nomor opsional: 509.2 ahli sains."},{"type":"note","text":"Tambahkan pada nomor dasar 925 notasi 3 - 9 dari Tabel 2 ."},{"type":"example","text":"Contoh: biografi ilmuwan Rusia 925.47 ."},{"type":"note","text":"Tambahkan pada nomor dasar 925 dengan mengikuti angka 5 dalam 510 - 590 ."},{"type":"example","text":"Contoh: biografi ahli matematika 925.1 (bukan 925.510), biografi ahli botani 925.8 (bukan 925.580)."}]'::jsonb,
            '[{"file":"Kelas 920-929.pdf","page":13,"raw_title":"925 Biografi Ahli Sains, Biografi Ilmuwan"}]'::jsonb,
            13,
            'Nomor opsional: 509.2 ahli sains.
Tambahkan pada nomor dasar 925 notasi 3 - 9 dari Tabel 2 .
Contoh: biografi ilmuwan Rusia 925.47 .
Tambahkan pada nomor dasar 925 dengan mengikuti angka 5 dalam 510 - 590 .
Contoh: biografi ahli matematika 925.1 (bukan 925.510), biografi ahli botani 925.8 (bukan 925.580).'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '926'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '926',
            'Biografi Ahli Teknologi',
            NULL,
            '926 Biografi Ahli Teknologi',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '920' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Biografi, Genealogi, Tanda Kehormatan"},{"type":"note","text":"Nomor opsional: 609.2 ahli teknologi, teknokrat, penemu, pemilik hak paten."},{"type":"note","text":"Biografi teknokrat, biografi penemu, biografi pemilik hak paten masuk ke kelas ini."},{"type":"note","text":"Tambahkan pada nomor dasar 926 notasi 3 - 9 dari Tabel 2 ."},{"type":"example","text":"Contoh: biografi teknokrat dari Eropa 926.4 , biografi penemu dari Amerika Serikat 926.74 ."},{"type":"note","text":"Tambahkan pada nomor dasar 926 dengan mengikuti angka 6 dalam 610 - 690 ."},{"type":"example","text":"Contoh: biografi ahli ilmu terapan 926 (bukan 926.600), biografi ahli kedokteran 926.1 (bukan 926.610)."}]'::jsonb,
            '[{"file":"Kelas 920-929.pdf","page":18,"raw_title":"926 Biografi Ahli Teknologi"}]'::jsonb,
            18,
            'Nomor opsional: 609.2 ahli teknologi, teknokrat, penemu, pemilik hak paten.
Biografi teknokrat, biografi penemu, biografi pemilik hak paten masuk ke kelas ini.
Tambahkan pada nomor dasar 926 notasi 3 - 9 dari Tabel 2 .
Contoh: biografi teknokrat dari Eropa 926.4 , biografi penemu dari Amerika Serikat 926.74 .
Tambahkan pada nomor dasar 926 dengan mengikuti angka 6 dalam 610 - 690 .
Contoh: biografi ahli ilmu terapan 926 (bukan 926.600), biografi ahli kedokteran 926.1 (bukan 926.610).'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '927'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '927',
            'Biografi Seniman dan Ahli Kesenian',
            NULL,
            '927 Biografi Seniman dan Ahli Kesenian',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '920' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Biografi, Genealogi, Tanda Kehormatan"},{"type":"note","text":"Nomor opsional: 700.92 ahli kesenian."},{"type":"note","text":"Tambahkan pada nomor dasar 927 notasi 3 - 9 dari Tabel 2 ."},{"type":"example","text":"Contoh: biografi seniman Prancis 927.44 ."},{"type":"note","text":"Tambahkan pada nomor dasar 927 dengan mengikuti angka 7 dalam 700 - 790 ."},{"type":"example","text":"Contoh: biografi seniman 927 (bukan 927.700), biografi musikus 927.8 (bukan 927.780)."}]'::jsonb,
            '[{"file":"Kelas 920-929.pdf","page":24,"raw_title":"927 Biografi Seniman dan Ahli Kesenian"}]'::jsonb,
            24,
            'Nomor opsional: 700.92 ahli kesenian.
Tambahkan pada nomor dasar 927 notasi 3 - 9 dari Tabel 2 .
Contoh: biografi seniman Prancis 927.44 .
Tambahkan pada nomor dasar 927 dengan mengikuti angka 7 dalam 700 - 790 .
Contoh: biografi seniman 927 (bukan 927.700), biografi musikus 927.8 (bukan 927.780).'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '928'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '928',
            'Biografi Ahli Sastra, Biografi Ahli Sejarah, Biografi Ahli Biografi, Biografi Ahli Genealogi',
            NULL,
            '928 Biografi Ahli Sastra, Biografi Ahli Sejarah, Biografi Ahli Biografi, Biografi Ahli Genealogi',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '920' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Biografi, Genealogi, Tanda Kehormatan"},{"type":"note","text":"Biografi sejarawan masuk ke kelas ini."},{"type":"note","text":"Begitu juga karya komprehensif tentang biografi sastrawan, penyair, penulis, dan pengarang."}]'::jsonb,
            '[{"file":"Kelas 920-929.pdf","page":29,"raw_title":"928 Biografi Ahli Sastra, Biografi Ahli Sejarah, Biografi Ahli Biografi, Biografi Ahli Genealogi"}]'::jsonb,
            29,
            'Biografi sejarawan masuk ke kelas ini.
Begitu juga karya komprehensif tentang biografi sastrawan, penyair, penulis, dan pengarang.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '929'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '929',
            'Genealogi, Nama, Tanda Kehormatan',
            NULL,
            '929 Genealogi, Nama, Tanda Kehormatan',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '920' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Biografi, Genealogi, Tanda Kehormatan"},{"type":"exclusion_note","text":"Jangan digunakan untuk insignia saja; kelaskan di nomor 929.9 ."},{"type":"exclusion_note","text":"Jangan digunakan untuk karya interdisipliner tentang nama; kelaskan di nomor 929.97 ."}]'::jsonb,
            '[{"file":"Kelas 920-929.pdf","page":30,"raw_title":"929 Genealogi, Nama, Tanda Kehormatan"}]'::jsonb,
            30,
            'Jangan digunakan untuk insignia saja; kelaskan di nomor 929.9 .
Jangan digunakan untuk karya interdisipliner tentang nama; kelaskan di nomor 929.97 .'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '930.1'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '930.1',
            'Arkeologi',
            NULL,
            '930.1 Arkeologi',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '930' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Dunia Kuno sampai Tahun 499"},{"type":"note","text":"Arkeologi: ilmu yang mempelajari sejarah purba kala dan masalah-masalah kepurbakalaan. Karya komprehensif tentang sejarah zaman"},{"type":"note","text":"prasejarah, karya komprehensif tentang sejarah zaman praaksara masuk ke kelas ini."},{"type":"note","text":"Begitu juga benda-benda bersejarah, benda peninggalan bersejarah."}]'::jsonb,
            '[{"file":"Kelas 930-939.pdf","page":2,"raw_title":"930.1 Arkeologi"}]'::jsonb,
            2,
            'Arkeologi: ilmu yang mempelajari sejarah purba kala dan masalah-masalah kepurbakalaan. Karya komprehensif tentang sejarah zaman
prasejarah, karya komprehensif tentang sejarah zaman praaksara masuk ke kelas ini.
Begitu juga benda-benda bersejarah, benda peninggalan bersejarah.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '930.01 - 930.09'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '930.01 - 930.09',
            'Subdivisi Standar dari Sejarah Dunia Kuno',
            NULL,
            '930.01 - 930.09 Subdivisi Standar dari Sejarah Dunia Kuno',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '930' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'number_range',
            'verified',
            'pending',
            TRUE,
            FALSE,
            '[{"type":"group_header","text":"Sejarah Dunia Kuno sampai Tahun 499"}]'::jsonb,
            '[{"file":"Kelas 930-939.pdf","page":1,"raw_title":"930.01 - 930.09 Subdivisi Standar dari Sejarah Dunia Kuno"}]'::jsonb,
            1,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '930.03'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '930.03',
            'Kamus Sejarah Dunia Kuno, Ensiklopedia Sejarah Dunia Kuno, Konkordans Sejarah Dunia Kuno',
            NULL,
            '930.03 Kamus Sejarah Dunia Kuno, Ensiklopedia Sejarah Dunia Kuno, Konkordans Sejarah Dunia Kuno',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '930' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Dunia Kuno sampai Tahun 499"}]'::jsonb,
            '[{"file":"Kelas 930-939.pdf","page":1,"raw_title":"930.03 Kamus Sejarah Dunia Kuno, Ensiklopedia Sejarah Dunia Kuno, Konkordans Sejarah Dunia Kuno"}]'::jsonb,
            1,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '930.05'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '930.05',
            'Terbitan Berseri Sejarah Dunia Kuno, Terbitan Berkala Sejarah Dunia Kuno',
            NULL,
            '930.05 Terbitan Berseri Sejarah Dunia Kuno, Terbitan Berkala Sejarah Dunia Kuno',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '930' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Dunia Kuno sampai Tahun 499"},{"type":"note","text":"Majalah sejarah dunia kuno, jurnal sejarah dunia kuno, buletin sejarah dunia kuno masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 930-939.pdf","page":1,"raw_title":"930.05 Terbitan Berseri Sejarah Dunia Kuno, Terbitan Berkala Sejarah Dunia Kuno"}]'::jsonb,
            1,
            'Majalah sejarah dunia kuno, jurnal sejarah dunia kuno, buletin sejarah dunia kuno masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '930.5'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '930.5',
            'Periode Abad 1 - 5, Tahun 1 - 499 M',
            NULL,
            '930.5 Periode Abad 1 - 5, Tahun 1 - 499 M',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '930' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Dunia Kuno sampai Tahun 499"}]'::jsonb,
            '[{"file":"Kelas 930-939.pdf","page":4,"raw_title":"930.5 Periode Abad 1 - 5, Tahun 1 - 499 M"}]'::jsonb,
            4,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '930.07'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '930.07',
            'Pendidikan Sejarah Dunia Kuno, Pelatihan Sejarah Dunia Kuno',
            NULL,
            '930.07 Pendidikan Sejarah Dunia Kuno, Pelatihan Sejarah Dunia Kuno',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '930' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Dunia Kuno sampai Tahun 499"},{"type":"exclusion_note","text":"Jangan digunakan untuk pendidikan sejarah umum; kelaskan di 907 ."}]'::jsonb,
            '[{"file":"Kelas 930-939.pdf","page":1,"raw_title":"930.07 Pendidikan Sejarah Dunia Kuno, Pelatihan Sejarah Dunia Kuno"}]'::jsonb,
            1,
            'Jangan digunakan untuk pendidikan sejarah umum; kelaskan di 907 .'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '931'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '931',
            'Sejarah Cina Tiongkok Kuno sampai Tahun 420 M',
            NULL,
            '931 Sejarah Cina Tiongkok Kuno sampai Tahun 420 M',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '930' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Dunia Kuno sampai Tahun 499"}]'::jsonb,
            '[{"file":"Kelas 930-939.pdf","page":4,"raw_title":"931 Sejarah Cina Tiongkok Kuno sampai Tahun 420 M"}]'::jsonb,
            4,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '932'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '932',
            'Sejarah Mesir Kuno sampai Tahun 640 M',
            NULL,
            '932 Sejarah Mesir Kuno sampai Tahun 640 M',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '930' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Dunia Kuno sampai Tahun 499"},{"type":"note","text":"Egyptology masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 930-939.pdf","page":4,"raw_title":"932 Sejarah Mesir Kuno sampai Tahun 640 M"}]'::jsonb,
            4,
            'Egyptology masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '933'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '933',
            'Sejarah Palestina Kuno sampai Tahun 70 M',
            NULL,
            '933 Sejarah Palestina Kuno sampai Tahun 70 M',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '930' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Dunia Kuno sampai Tahun 499"},{"type":"note","text":"Sejarah Israel kuno masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 930-939.pdf","page":5,"raw_title":"933 Sejarah Palestina Kuno sampai Tahun 70 M"}]'::jsonb,
            5,
            'Sejarah Israel kuno masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '934'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '934',
            'Sejarah Asia Selatan Kuno sampai Tahun 647 M, Sejarah India sampai Tahun 647 M',
            NULL,
            '934 Sejarah Asia Selatan Kuno sampai Tahun 647 M, Sejarah India sampai Tahun 647 M',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '930' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Dunia Kuno sampai Tahun 499"},{"type":"note","text":"Karya komprehensif tentang sejarah Asia kuno masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 930-939.pdf","page":6,"raw_title":"934 Sejarah Asia Selatan Kuno sampai Tahun 647 M, Sejarah India sampai Tahun 647 M"}]'::jsonb,
            6,
            'Karya komprehensif tentang sejarah Asia kuno masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '935'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '935',
            'Sejarah Mesopotamia dan Dataran Tinggi Iran sampai Tahun 647 M',
            NULL,
            '935 Sejarah Mesopotamia dan Dataran Tinggi Iran sampai Tahun 647 M',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '930' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Dunia Kuno sampai Tahun 499"},{"type":"note","text":"Sejarah Mesopotamia dan Dataran Tinggi Iran atau sejarah Mesopotamia saja masuk ke kelas ini."},{"type":"exclusion_note","text":"Jangan digunakan untuk sejarah Dataran Tinggi Iran saja; kelaskan di 935.7 ."}]'::jsonb,
            '[{"file":"Kelas 930-939.pdf","page":7,"raw_title":"935 Sejarah Mesopotamia dan Dataran Tinggi Iran sampai Tahun 647 M"}]'::jsonb,
            7,
            'Sejarah Mesopotamia dan Dataran Tinggi Iran atau sejarah Mesopotamia saja masuk ke kelas ini.
Jangan digunakan untuk sejarah Dataran Tinggi Iran saja; kelaskan di 935.7 .'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '936'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '936',
            'Sejarah Eropa Barat dan Utara Kuno sampai Tahun 499 M',
            NULL,
            '936 Sejarah Eropa Barat dan Utara Kuno sampai Tahun 499 M',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '930' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Dunia Kuno sampai Tahun 499"},{"type":"note","text":"Karya komprehensif tentang sejarah Eropa kuno masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 930-939.pdf","page":8,"raw_title":"936 Sejarah Eropa Barat dan Utara Kuno sampai Tahun 499 M"}]'::jsonb,
            8,
            'Karya komprehensif tentang sejarah Eropa kuno masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '937'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '937',
            'Sejarah Semenanjung Italia Kuno sampai Tahun 476',
            NULL,
            '937 Sejarah Semenanjung Italia Kuno sampai Tahun 476',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '930' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Dunia Kuno sampai Tahun 499"},{"type":"note","text":"Sejarah Mediterania kuno masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 930-939.pdf","page":10,"raw_title":"937 Sejarah Semenanjung Italia Kuno sampai Tahun 476"}]'::jsonb,
            10,
            'Sejarah Mediterania kuno masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '938'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '938',
            'Sejarah Yunani Kuno sampai Tahun 323, Sejarah Dunia Helenistik',
            NULL,
            '938 Sejarah Yunani Kuno sampai Tahun 323, Sejarah Dunia Helenistik',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '930' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Dunia Kuno sampai Tahun 499"},{"type":"note","text":"Karya komprehensif tentang kebudayaan Helenisme masuk ke kelas ini."},{"type":"exclusion_note","text":"Jangan digunakan untuk sejarah Yunani kuno periode Helenstik; kelaskan di 938.08 ."}]'::jsonb,
            '[{"file":"Kelas 930-939.pdf","page":11,"raw_title":"938 Sejarah Yunani Kuno sampai Tahun 323, Sejarah Dunia Helenistik"}]'::jsonb,
            11,
            'Karya komprehensif tentang kebudayaan Helenisme masuk ke kelas ini.
Jangan digunakan untuk sejarah Yunani kuno periode Helenstik; kelaskan di 938.08 .'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '939'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '939',
            'Sejarah Dunia Kuno Lainnya',
            NULL,
            '939 Sejarah Dunia Kuno Lainnya',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '930' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Dunia Kuno sampai Tahun 499"}]'::jsonb,
            '[{"file":"Kelas 930-939.pdf","page":12,"raw_title":"939 Sejarah Dunia Kuno Lainnya"}]'::jsonb,
            12,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '940.1'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '940.1',
            'Sejarah Awal Eropa Modern sampai Tahun 1453',
            NULL,
            '940.1 Sejarah Awal Eropa Modern sampai Tahun 1453',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '940' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Eropa"},{"type":"note","text":"Sejarah Eropa modern pada Abad Pertengahan tahun 476 - 1453 masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 940-949.pdf","page":1,"raw_title":"940.1 Sejarah Awal Eropa Modern sampai Tahun 1453"}]'::jsonb,
            1,
            'Sejarah Eropa modern pada Abad Pertengahan tahun 476 - 1453 masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '940.01 - 940.09'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '940.01 - 940.09',
            'Subdivisi Standar dari Sejarah Eropa Modern',
            NULL,
            '940.01 - 940.09 Subdivisi Standar dari Sejarah Eropa Modern',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '940' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'number_range',
            'verified',
            'pending',
            TRUE,
            FALSE,
            '[{"type":"group_header","text":"Sejarah Eropa"}]'::jsonb,
            '[{"file":"Kelas 940-949.pdf","page":1,"raw_title":"940.01 - 940.09 Subdivisi Standar dari Sejarah Eropa Modern"}]'::jsonb,
            1,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '940.03'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '940.03',
            'Kamus Sejarah Eropa Modern, Ensiklopedia Sejarah Eropa Modern, Konkordans Sejarah Eropa Modern',
            NULL,
            '940.03 Kamus Sejarah Eropa Modern, Ensiklopedia Sejarah Eropa Modern, Konkordans Sejarah Eropa Modern',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '940' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Eropa"}]'::jsonb,
            '[{"file":"Kelas 940-949.pdf","page":1,"raw_title":"940.03 Kamus Sejarah Eropa Modern, Ensiklopedia Sejarah Eropa Modern, Konkordans Sejarah Eropa Modern"}]'::jsonb,
            1,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '940.3'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '940.3',
            'Perang Dunia I Tahun 1914 - 1918',
            NULL,
            '940.3 Perang Dunia I Tahun 1914 - 1918',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '940' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Eropa"},{"type":"note","text":"Karya komprehensif tentang sejarah Perang Dunia I masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 940-949.pdf","page":3,"raw_title":"940.3 Perang Dunia I Tahun 1914 - 1918"}]'::jsonb,
            3,
            'Karya komprehensif tentang sejarah Perang Dunia I masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '940.4'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '940.4',
            'Sejarah Militer pada Perang Dunia I',
            NULL,
            '940.4 Sejarah Militer pada Perang Dunia I',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '940' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Eropa"}]'::jsonb,
            '[{"file":"Kelas 940-949.pdf","page":3,"raw_title":"940.4 Sejarah Militer pada Perang Dunia I"}]'::jsonb,
            3,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '940.05'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '940.05',
            'Terbitan Berseri Sejarah Eropa Modern, Terbitan Berkala Sejarah Eropa Modern',
            NULL,
            '940.05 Terbitan Berseri Sejarah Eropa Modern, Terbitan Berkala Sejarah Eropa Modern',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '940' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Eropa"},{"type":"note","text":"Majalah sejarah Eropa Modern, jurnal sejarah Eropa Modern, buletin sejarah Eropa Modern masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 940-949.pdf","page":1,"raw_title":"940.05 Terbitan Berseri Sejarah Eropa Modern, Terbitan Berkala Sejarah Eropa Modern"}]'::jsonb,
            1,
            'Majalah sejarah Eropa Modern, jurnal sejarah Eropa Modern, buletin sejarah Eropa Modern masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '940.5'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '940.5',
            'Sejarah Eropa Modern Tahun 1918 - 1938',
            NULL,
            '940.5 Sejarah Eropa Modern Tahun 1918 - 1938',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '940' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Eropa"}]'::jsonb,
            '[{"file":"Kelas 940-949.pdf","page":4,"raw_title":"940.5 Sejarah Eropa Modern Tahun 1918 - 1938"}]'::jsonb,
            4,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '940.07'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '940.07',
            'Pendidikan Sejarah Eropa Modern, Pelatihan Sejarah Eropa Modern',
            NULL,
            '940.07 Pendidikan Sejarah Eropa Modern, Pelatihan Sejarah Eropa Modern',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '940' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Eropa"}]'::jsonb,
            '[{"file":"Kelas 940-949.pdf","page":1,"raw_title":"940.07 Pendidikan Sejarah Eropa Modern, Pelatihan Sejarah Eropa Modern"}]'::jsonb,
            1,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '940.21'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '940.21',
            'Sejarah Eropa Modern Tahun 1453 - 1517, Sejarah Eropa Modern Periode Renaissance',
            NULL,
            '940.21 Sejarah Eropa Modern Tahun 1453 - 1517, Sejarah Eropa Modern Periode Renaissance',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '940' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Eropa"},{"type":"note","text":"Sejarah Eropa modern abad 15 masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 940-949.pdf","page":2,"raw_title":"940.21 Sejarah Eropa Modern Tahun 1453 - 1517, Sejarah Eropa Modern Periode Renaissance"}]'::jsonb,
            2,
            'Sejarah Eropa modern abad 15 masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '940.23'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '940.23',
            'Sejarah Eropa Modern Tahun 1517 - 1648',
            NULL,
            '940.23 Sejarah Eropa Modern Tahun 1517 - 1648',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '940' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Eropa"},{"type":"note","text":"Sejarah Eropa modern abad 16 masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 940-949.pdf","page":2,"raw_title":"940.23 Sejarah Eropa Modern Tahun 1517 - 1648"}]'::jsonb,
            2,
            'Sejarah Eropa modern abad 16 masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '940.24'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '940.24',
            'Sejarah Eropa Modern Periode Perang Tigapuluh Tahun, Tahun 1618 - 1648',
            NULL,
            '940.24 Sejarah Eropa Modern Periode Perang Tigapuluh Tahun, Tahun 1618 - 1648',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '940' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Eropa"}]'::jsonb,
            '[{"file":"Kelas 940-949.pdf","page":2,"raw_title":"940.24 Sejarah Eropa Modern Periode Perang Tigapuluh Tahun, Tahun 1618 - 1648"}]'::jsonb,
            2,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '940.27'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '940.27',
            'Sejarah Eropa Modern Periode Revolusi Prancis dan Periode Napoleon I, Tahun 1789 - 1815',
            NULL,
            '940.27 Sejarah Eropa Modern Periode Revolusi Prancis dan Periode Napoleon I, Tahun 1789 - 1815',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '940' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Eropa"},{"type":"note","text":"Karya komprehensif tentang Perang Napoleon masuk ke kelas ini."},{"type":"note","text":"Begitu juga Perang Spanyol tahun 1807 - 1814."},{"type":"exclusion_note","text":"Jangan digunakan untuk karya komprehensif tentang Revolusi Prancis; kelaskan di 944.04 ."},{"type":"exclusion_note","text":"Jangan digunakan untuk Napoleon I; kelaskan di 944.05 . Jangan digunakan untuk Napoleon III; kelaskan di 944.07 ."}]'::jsonb,
            '[{"file":"Kelas 940-949.pdf","page":3,"raw_title":"940.27 Sejarah Eropa Modern Periode Revolusi Prancis dan Periode Napoleon I, Tahun 1789 - 1815"}]'::jsonb,
            3,
            'Karya komprehensif tentang Perang Napoleon masuk ke kelas ini.
Begitu juga Perang Spanyol tahun 1807 - 1814.
Jangan digunakan untuk karya komprehensif tentang Revolusi Prancis; kelaskan di 944.04 .
Jangan digunakan untuk Napoleon I; kelaskan di 944.05 . Jangan digunakan untuk Napoleon III; kelaskan di 944.07 .'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '940.28'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '940.28',
            'Sejarah Eropa Modern Tahun 1815 - 1914',
            NULL,
            '940.28 Sejarah Eropa Modern Tahun 1815 - 1914',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '940' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Eropa"},{"type":"note","text":"Karya komprehensif sejarah Eropa modern abad 19 dan 20 masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 940-949.pdf","page":3,"raw_title":"940.28 Sejarah Eropa Modern Tahun 1815 - 1914"}]'::jsonb,
            3,
            'Karya komprehensif sejarah Eropa modern abad 19 dan 20 masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '940.252'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '940.252',
            'Sejarah Eropa Modern Tahun 1648 - 1715',
            NULL,
            '940.252 Sejarah Eropa Modern Tahun 1648 - 1715',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '940' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Eropa"},{"type":"note","text":"Sejarah Eropa modern abad 17 masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 940-949.pdf","page":2,"raw_title":"940.252 Sejarah Eropa Modern Tahun 1648 - 1715"}]'::jsonb,
            2,
            'Sejarah Eropa modern abad 17 masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '940.253'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '940.253',
            'Sejarah Eropa Modern Tahun 1715 - 1789',
            NULL,
            '940.253 Sejarah Eropa Modern Tahun 1715 - 1789',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '940' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Eropa"},{"type":"note","text":"Sejarah Eropa modern abad 18 masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 940-949.pdf","page":2,"raw_title":"940.253 Sejarah Eropa Modern Tahun 1715 - 1789"}]'::jsonb,
            2,
            'Sejarah Eropa modern abad 18 masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '940.54251 - 940.54252'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '940.54251 - 940.54252',
            'Medan Perang Dunia II di Cina, Korea, Jepang, dan Sekitarnya',
            NULL,
            '940.54251 - 940.54252 Medan Perang Dunia II di Cina, Korea, Jepang, dan Sekitarnya',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '940' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'number_range',
            'verified',
            'pending',
            TRUE,
            FALSE,
            '[{"type":"group_header","text":"Sejarah Eropa"},{"type":"note","text":"Tambahkan pada nomor dasar 940.5425 dengan mengikuti angka 5 notasi 51 - 52 dari Tabel 2 ."},{"type":"example","text":"Contoh: pertempuran di Jepang 940.54252 (bukan 940.542552)."}]'::jsonb,
            '[{"file":"Kelas 940-949.pdf","page":6,"raw_title":"940.54251 - 940.54252 Medan Perang Dunia II di Cina, Korea, Jepang, dan Sekitarnya"}]'::jsonb,
            6,
            'Tambahkan pada nomor dasar 940.5425 dengan mengikuti angka 5 notasi 51 - 52 dari Tabel 2 .
Contoh: pertempuran di Jepang 940.54252 (bukan 940.542552).'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '941'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '941',
            'Kepulauan Britania, Sejarah Kepulauan Britania, Sejarah Kepulauan Britania Modern',
            NULL,
            '941 Kepulauan Britania, Sejarah Kepulauan Britania, Sejarah Kepulauan Britania Modern',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '940' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Eropa"},{"type":"note","text":"Britania Raya, United Kingdom masuk ke kelas ini. Sejarah Kepulauan Britania modern mulai tahun 1066 masuk ke kelas ini."},{"type":"note","text":"Begitu juga sejarah Kepulauan Britania periode sekarang."},{"type":"exclusion_note","text":"Jangan digunakan untuk sejarah Inggris dan Wales; kelaskan di 942 ."}]'::jsonb,
            '[{"file":"Kelas 940-949.pdf","page":7,"raw_title":"941 Kepulauan Britania, Sejarah Kepulauan Britania, Sejarah Kepulauan Britania Modern"}]'::jsonb,
            7,
            'Britania Raya, United Kingdom masuk ke kelas ini. Sejarah Kepulauan Britania modern mulai tahun 1066 masuk ke kelas ini.
Begitu juga sejarah Kepulauan Britania periode sekarang.
Jangan digunakan untuk sejarah Inggris dan Wales; kelaskan di 942 .'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '942'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '942',
            'Inggris dan Wales',
            NULL,
            '942 Inggris dan Wales',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '940' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Eropa"},{"type":"note","text":"Sejarah Inggris dan Wales atau sejarah Inggris saja masuk ke kelas ini."},{"type":"note","text":"Begitu juga sejarah Inggris dan Wales modern atau sejarah Inggris modern saja."}]'::jsonb,
            '[{"file":"Kelas 940-949.pdf","page":9,"raw_title":"942 Inggris dan Wales"}]'::jsonb,
            9,
            'Sejarah Inggris dan Wales atau sejarah Inggris saja masuk ke kelas ini.
Begitu juga sejarah Inggris dan Wales modern atau sejarah Inggris modern saja.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '943'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '943',
            'Jerman dan Eropa Tengah, Sejarah Jerman Modern dan Eropa Tengah Modern',
            NULL,
            '943 Jerman dan Eropa Tengah, Sejarah Jerman Modern dan Eropa Tengah Modern',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '940' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Eropa"}]'::jsonb,
            '[{"file":"Kelas 940-949.pdf","page":10,"raw_title":"943 Jerman dan Eropa Tengah, Sejarah Jerman Modern dan Eropa Tengah Modern"}]'::jsonb,
            10,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '944'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '944',
            'Prancis dan Monako, Sejarah Prancis dan Monako',
            NULL,
            '944 Prancis dan Monako, Sejarah Prancis dan Monako',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '940' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Eropa"},{"type":"note","text":"Sejarah Prancis dan Monako atau sejarah Prancis saja masuk ke kelas ini."},{"type":"exclusion_note","text":"Jangan digunakan untuk sejarah Monako saja; kelaskan di 944.949 ."}]'::jsonb,
            '[{"file":"Kelas 940-949.pdf","page":15,"raw_title":"944 Prancis dan Monako, Sejarah Prancis dan Monako"}]'::jsonb,
            15,
            'Sejarah Prancis dan Monako atau sejarah Prancis saja masuk ke kelas ini.
Jangan digunakan untuk sejarah Monako saja; kelaskan di 944.949 .'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '945'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '945',
            'Italia, San Marino, Vatican City, Malta; Sejarah Italia, San Marino, Vatican City, Malta',
            NULL,
            '945 Italia, San Marino, Vatican City, Malta; Sejarah Italia, San Marino, Vatican City, Malta',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '940' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Eropa"},{"type":"note","text":"Sejarah Italia, San Marino, Vatican City, Malta atau sejarah Italia saja masuk ke kelas ini."},{"type":"note","text":"Begitu juga sejarah Semenanjung Italia modern."},{"type":"exclusion_note","text":"Jangan digunakan untuk sejarah San Marino saja; kelaskan di 945.49 ."},{"type":"exclusion_note","text":"Jangan digunakan untuk sejarah Vatican City saja; kelaskan di 945.634 ."},{"type":"exclusion_note","text":"Jangan digunakan untuk sejarah Malta saja; kelaskan di 945.85 ."}]'::jsonb,
            '[{"file":"Kelas 940-949.pdf","page":17,"raw_title":"945 Italia, San Marino, Vatican City, Malta; Sejarah Italia, San Marino, Vatican City, Malta"}]'::jsonb,
            17,
            'Sejarah Italia, San Marino, Vatican City, Malta atau sejarah Italia saja masuk ke kelas ini.
Begitu juga sejarah Semenanjung Italia modern.
Jangan digunakan untuk sejarah San Marino saja; kelaskan di 945.49 .
Jangan digunakan untuk sejarah Vatican City saja; kelaskan di 945.634 .
Jangan digunakan untuk sejarah Malta saja; kelaskan di 945.85 .'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '946'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '946',
            'Spanyol, Andorra, Gibraltar, Portugal; Sejarah Spanyol, Andorra, Gibraltar, Portugal',
            NULL,
            '946 Spanyol, Andorra, Gibraltar, Portugal; Sejarah Spanyol, Andorra, Gibraltar, Portugal',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '940' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Eropa"},{"type":"note","text":"Sejarah Spanyol, Andorra, Gibraltar, Portugal atau sejarah Spanyol saja masuk ke kelas ini. Sejarah Semenanjung Iberia modern"},{"type":"note","text":"masuk ke kelas ini."},{"type":"exclusion_note","text":"Jangan digunakan untuk sejarah Andorra saja; kelaskan di 946.79 . Jangan digunakan untuk sejarah Gibraltar saja; kelaskan di 946.89 ."},{"type":"exclusion_note","text":"Jangan digunakan untuk sejarah Portugal saja; kelaskan di 946.9 ."}]'::jsonb,
            '[{"file":"Kelas 940-949.pdf","page":20,"raw_title":"946 Spanyol, Andorra, Gibraltar, Portugal; Sejarah Spanyol, Andorra, Gibraltar, Portugal"}]'::jsonb,
            20,
            'Sejarah Spanyol, Andorra, Gibraltar, Portugal atau sejarah Spanyol saja masuk ke kelas ini. Sejarah Semenanjung Iberia modern
masuk ke kelas ini.
Jangan digunakan untuk sejarah Andorra saja; kelaskan di 946.79 . Jangan digunakan untuk sejarah Gibraltar saja; kelaskan di 946.89 .
Jangan digunakan untuk sejarah Portugal saja; kelaskan di 946.9 .'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '947'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '947',
            'Rusia dan Negara-negara Eropa Timur, Sejarah Rusia dan Negara-negara Eropa Timur',
            NULL,
            '947 Rusia dan Negara-negara Eropa Timur, Sejarah Rusia dan Negara-negara Eropa Timur',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '940' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Eropa"},{"type":"note","text":"Sejarah Rusia dan Eropa Timur atau sejarah Rusia saja masuk ke kelas ini. Sejarah Rusia modern, sejarah Eropa Timur modern masuk"},{"type":"note","text":"ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 940-949.pdf","page":22,"raw_title":"947 Rusia dan Negara-negara Eropa Timur, Sejarah Rusia dan Negara-negara Eropa Timur"}]'::jsonb,
            22,
            'Sejarah Rusia dan Eropa Timur atau sejarah Rusia saja masuk ke kelas ini. Sejarah Rusia modern, sejarah Eropa Timur modern masuk
ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '948'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '948',
            'Skandinavia, Eropa Utara, Sejarah Skandinavia, Sejarah Eropa Utara',
            NULL,
            '948 Skandinavia, Eropa Utara, Sejarah Skandinavia, Sejarah Eropa Utara',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '940' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Eropa"}]'::jsonb,
            '[{"file":"Kelas 940-949.pdf","page":24,"raw_title":"948 Skandinavia, Eropa Utara, Sejarah Skandinavia, Sejarah Eropa Utara"}]'::jsonb,
            24,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '949'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '949',
            'Negara-negara Eropa Lainnya, Sejarah Negara-negara Eropa Lainnya',
            NULL,
            '949 Negara-negara Eropa Lainnya, Sejarah Negara-negara Eropa Lainnya',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '940' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Eropa"}]'::jsonb,
            '[{"file":"Kelas 940-949.pdf","page":28,"raw_title":"949 Negara-negara Eropa Lainnya, Sejarah Negara-negara Eropa Lainnya"}]'::jsonb,
            28,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '950.1'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '950.1',
            'Sejarah Awal Asia sampai Tahun 1162',
            NULL,
            '950.1 Sejarah Awal Asia sampai Tahun 1162',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '950' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Asia"},{"type":"note","text":"sejarah Asia abad 12 masuk ke kelas ini"}]'::jsonb,
            '[{"file":"Kelas 950-959.pdf","page":1,"raw_title":"950.1 Sejarah Awal Asia sampai Tahun 1162"}]'::jsonb,
            1,
            'sejarah Asia abad 12 masuk ke kelas ini'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '950.01 - 950.09'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '950.01 - 950.09',
            'Subdivisi Standar dari Sejarah Asia',
            NULL,
            '950.01 - 950.09 Subdivisi Standar dari Sejarah Asia',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '950' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'number_range',
            'verified',
            'pending',
            TRUE,
            FALSE,
            '[{"type":"group_header","text":"Sejarah Asia"}]'::jsonb,
            '[{"file":"Kelas 950-959.pdf","page":1,"raw_title":"950.01 - 950.09 Subdivisi Standar dari Sejarah Asia"}]'::jsonb,
            1,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '950.2'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '950.2',
            'Sejarah Asia Periode Tahun 1162 - 1480, Kekaisaran Mongol',
            NULL,
            '950.2 Sejarah Asia Periode Tahun 1162 - 1480, Kekaisaran Mongol',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '950' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Asia"},{"type":"note","text":"karya komprehensif tentang Kekaisaran Mongol masuk ke kelas ini"},{"type":"note","text":"Begitu juga periode Genghis Khan/Jenghis Khan, Kublai Khan/Kubilai Khan, Tamerlene/Timurlenk"},{"type":"note","text":"Begitu juga sejarah Asia abad 13 - 19"}]'::jsonb,
            '[{"file":"Kelas 950-959.pdf","page":1,"raw_title":"950.2 Sejarah Asia Periode Tahun 1162 - 1480, Kekaisaran Mongol"}]'::jsonb,
            1,
            'karya komprehensif tentang Kekaisaran Mongol masuk ke kelas ini
Begitu juga periode Genghis Khan/Jenghis Khan, Kublai Khan/Kubilai Khan, Tamerlene/Timurlenk
Begitu juga sejarah Asia abad 13 - 19'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '950.03'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '950.03',
            'Kamus Sejarah Asia, Ensiklopedia Sejarah Asia, Konkordans Sejarah Asia',
            NULL,
            '950.03 Kamus Sejarah Asia, Ensiklopedia Sejarah Asia, Konkordans Sejarah Asia',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '950' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Asia"}]'::jsonb,
            '[{"file":"Kelas 950-959.pdf","page":1,"raw_title":"950.03 Kamus Sejarah Asia, Ensiklopedia Sejarah Asia, Konkordans Sejarah Asia"}]'::jsonb,
            1,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '950.3'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '950.3',
            'Sejarah Asia Periode Kolonisasi Eropa Tahun 1480 - 1904',
            NULL,
            '950.3 Sejarah Asia Periode Kolonisasi Eropa Tahun 1480 - 1904',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '950' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Asia"},{"type":"note","text":"sejarah umum penjajahan bangsa Eropa atas Asia masuk ke kelas ini"},{"type":"exclusion_note","text":"Jangan digunakan untuk sejarah penjajahan Eropa di negara Asia tertentu; kelaskan sesuai subjeknya masing-masing Contoh:"}]'::jsonb,
            '[{"file":"Kelas 950-959.pdf","page":2,"raw_title":"950.3 Sejarah Asia Periode Kolonisasi Eropa Tahun 1480 - 1904"}]'::jsonb,
            2,
            'sejarah umum penjajahan bangsa Eropa atas Asia masuk ke kelas ini
Jangan digunakan untuk sejarah penjajahan Eropa di negara Asia tertentu; kelaskan sesuai subjeknya masing-masing Contoh:'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '950.05'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '950.05',
            'Terbitan Berseri Sejarah Asia, Terbitan Berkala Sejarah Asia',
            NULL,
            '950.05 Terbitan Berseri Sejarah Asia, Terbitan Berkala Sejarah Asia',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '950' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Asia"},{"type":"note","text":"majalah sejarah Asia, jurnal sejarah Asia, buletin sejarah Asia masuk ke kelas ini"}]'::jsonb,
            '[{"file":"Kelas 950-959.pdf","page":1,"raw_title":"950.05 Terbitan Berseri Sejarah Asia, Terbitan Berkala Sejarah Asia"}]'::jsonb,
            1,
            'majalah sejarah Asia, jurnal sejarah Asia, buletin sejarah Asia masuk ke kelas ini'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '950.07'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '950.07',
            'Pendidikan Sejarah Asia, Pelatihan Sejarah Asia',
            NULL,
            '950.07 Pendidikan Sejarah Asia, Pelatihan Sejarah Asia',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '950' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Asia"}]'::jsonb,
            '[{"file":"Kelas 950-959.pdf","page":1,"raw_title":"950.07 Pendidikan Sejarah Asia, Pelatihan Sejarah Asia"}]'::jsonb,
            1,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '950.41'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '950.41',
            'Sejarah Asia Tahun 1905 - 1945',
            NULL,
            '950.41 Sejarah Asia Tahun 1905 - 1945',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '950' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Asia"}]'::jsonb,
            '[{"file":"Kelas 950-959.pdf","page":2,"raw_title":"950.41 Sejarah Asia Tahun 1905 - 1945"}]'::jsonb,
            2,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '950.42'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '950.42',
            'Sejarah Asia Tahun 1945 - 1999',
            NULL,
            '950.42 Sejarah Asia Tahun 1945 - 1999',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '950' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Asia"},{"type":"note","text":"sejarah Asia abad 20 masuk ke kelas ini"}]'::jsonb,
            '[{"file":"Kelas 950-959.pdf","page":2,"raw_title":"950.42 Sejarah Asia Tahun 1945 - 1999"}]'::jsonb,
            2,
            'sejarah Asia abad 20 masuk ke kelas ini'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '950.43'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '950.43',
            'Sejarah Asia mulai Tahun 2000',
            NULL,
            '950.43 Sejarah Asia mulai Tahun 2000',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '950' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Asia"},{"type":"note","text":"sejarah Asia periode sekarang masuk ke kelas ini"},{"type":"note","text":"Cina Tiongkok dan Sekitarnya"}]'::jsonb,
            '[{"file":"Kelas 950-959.pdf","page":2,"raw_title":"950.43 Sejarah Asia mulai Tahun 2000"}]'::jsonb,
            2,
            'sejarah Asia periode sekarang masuk ke kelas ini
Cina Tiongkok dan Sekitarnya'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '951'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '951',
            'Cina Tiongkok, Sejarah Cina Tiongkok Modern',
            NULL,
            '951 Cina Tiongkok, Sejarah Cina Tiongkok Modern',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '950' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Asia"}]'::jsonb,
            '[{"file":"Kelas 950-959.pdf","page":2,"raw_title":"951 Cina Tiongkok, Sejarah Cina Tiongkok Modern"}]'::jsonb,
            2,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '952'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '952',
            'Jepang, Sejarah Jepang',
            NULL,
            '952 Jepang, Sejarah Jepang',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '950' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Asia"}]'::jsonb,
            '[{"file":"Kelas 950-959.pdf","page":6,"raw_title":"952 Jepang, Sejarah Jepang"}]'::jsonb,
            6,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '953'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '953',
            'Semenanjung Arabia dan Sekitarnya, Sejarah Semenanjung Arabia Modern dan Sekitarnya',
            NULL,
            '953 Semenanjung Arabia dan Sekitarnya, Sejarah Semenanjung Arabia Modern dan Sekitarnya',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '950' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Asia"},{"type":"exclusion_note","text":"Jangan digunakan untuk sejarah Arab Saudi; kelaskan di 953.8"}]'::jsonb,
            '[{"file":"Kelas 950-959.pdf","page":7,"raw_title":"953 Semenanjung Arabia dan Sekitarnya, Sejarah Semenanjung Arabia Modern dan Sekitarnya"}]'::jsonb,
            7,
            'Jangan digunakan untuk sejarah Arab Saudi; kelaskan di 953.8'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '954'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '954',
            'India dan Negara-negara Asia Selatan, Sejarah India dan Negara-negara Asia Selatan',
            NULL,
            '954 India dan Negara-negara Asia Selatan, Sejarah India dan Negara-negara Asia Selatan',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '950' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Asia"},{"type":"note","text":"sejarah Asia Selatan masuk ke kelas ini"},{"type":"note","text":"Begitu juga sejarah India modern"}]'::jsonb,
            '[{"file":"Kelas 950-959.pdf","page":9,"raw_title":"954 India dan Negara-negara Asia Selatan, Sejarah India dan Negara-negara Asia Selatan"}]'::jsonb,
            9,
            'sejarah Asia Selatan masuk ke kelas ini
Begitu juga sejarah India modern'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '955'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '955',
            'Iran, Sejarah Iran Modern',
            NULL,
            '955 Iran, Sejarah Iran Modern',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '950' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Asia"}]'::jsonb,
            '[{"file":"Kelas 950-959.pdf","page":13,"raw_title":"955 Iran, Sejarah Iran Modern"}]'::jsonb,
            13,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '956'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '956',
            'Timur Tengah, Timur Dekat, Sejarah Timur Tengah, Sejarah Timur Dekat',
            NULL,
            '956 Timur Tengah, Timur Dekat, Sejarah Timur Tengah, Sejarah Timur Dekat',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '950' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Asia"},{"type":"note","text":"sejarah Timur Tengah modern, sejarah Timur Dekat modern masuk ke kelas ini"}]'::jsonb,
            '[{"file":"Kelas 950-959.pdf","page":14,"raw_title":"956 Timur Tengah, Timur Dekat, Sejarah Timur Tengah, Sejarah Timur Dekat"}]'::jsonb,
            14,
            'sejarah Timur Tengah modern, sejarah Timur Dekat modern masuk ke kelas ini'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '957'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '957',
            'Siberia, Sejarah Siberia',
            NULL,
            '957 Siberia, Sejarah Siberia',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '950' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Asia"}]'::jsonb,
            '[{"file":"Kelas 950-959.pdf","page":20,"raw_title":"957 Siberia, Sejarah Siberia"}]'::jsonb,
            20,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '958'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '958',
            'Asia Tengah, Sejarah Asia Tengah Modern',
            NULL,
            '958 Asia Tengah, Sejarah Asia Tengah Modern',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '950' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Asia"}]'::jsonb,
            '[{"file":"Kelas 950-959.pdf","page":20,"raw_title":"958 Asia Tengah, Sejarah Asia Tengah Modern"}]'::jsonb,
            20,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959',
            'Asia Tenggara, Sejarah Asia Tenggara',
            NULL,
            '959 Asia Tenggara, Sejarah Asia Tenggara',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '950' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Asia"}]'::jsonb,
            '[{"file":"Kelas 950-959.pdf","page":22,"raw_title":"959 Asia Tenggara, Sejarah Asia Tenggara"}]'::jsonb,
            22,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '960.1'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '960.1',
            'Sejarah Awal Afrika sampai Tahun 640',
            NULL,
            '960.1 Sejarah Awal Afrika sampai Tahun 640',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '960' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Afrika"}]'::jsonb,
            '[{"file":"Kelas 960-969.pdf","page":2,"raw_title":"960.1 Sejarah Awal Afrika sampai Tahun 640"}]'::jsonb,
            2,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '960.01 - 960.09'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '960.01 - 960.09',
            'Tabel 1 Subdivisi Standar dari Sejarah Afrika',
            NULL,
            '960.01 - 960.09 Tabel 1 Subdivisi Standar dari Sejarah Afrika',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '960' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'number_range',
            'verified',
            'pending',
            TRUE,
            FALSE,
            '[{"type":"group_header","text":"Sejarah Afrika"}]'::jsonb,
            '[{"file":"Kelas 960-969.pdf","page":1,"raw_title":"960.01 - 960.09 Tabel 1 Subdivisi Standar dari Sejarah Afrika"}]'::jsonb,
            1,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '960.2'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '960.2',
            'Sejarah Afrika Periode Tahun 641 - 1885',
            NULL,
            '960.2 Sejarah Afrika Periode Tahun 641 - 1885',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '960' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Afrika"},{"type":"note","text":"sejarah Afrika abad 7 sampai abad 15 masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 960-969.pdf","page":2,"raw_title":"960.2 Sejarah Afrika Periode Tahun 641 - 1885"}]'::jsonb,
            2,
            'sejarah Afrika abad 7 sampai abad 15 masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '960.03'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '960.03',
            'Kamus Sejarah Afrika, Ensiklopedia Sejarah Afrika, Konkordans Sejarah Afrika',
            NULL,
            '960.03 Kamus Sejarah Afrika, Ensiklopedia Sejarah Afrika, Konkordans Sejarah Afrika',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '960' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Afrika"}]'::jsonb,
            '[{"file":"Kelas 960-969.pdf","page":1,"raw_title":"960.03 Kamus Sejarah Afrika, Ensiklopedia Sejarah Afrika, Konkordans Sejarah Afrika"}]'::jsonb,
            1,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '960.05'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '960.05',
            'Terbitan Berseri Sejarah Afrika, Terbitan Berkala Sejarah Afrika',
            NULL,
            '960.05 Terbitan Berseri Sejarah Afrika, Terbitan Berkala Sejarah Afrika',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '960' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Afrika"},{"type":"note","text":"majalah sejarah Afrika, jurnal sejarah Afrika, buletin sejarah Afrika masuk ke kelas ini."},{"type":"note","text":"sejarah Afrika Utara periode sekarang masuk ke kelas ini."},{"type":"note","text":"Tunisia"},{"type":"note","text":"sejarah Tunisia periode sekarang masuk ke kelas ini."},{"type":"note","text":"Libya"}]'::jsonb,
            '[{"file":"Kelas 960-969.pdf","page":1,"raw_title":"960.05 Terbitan Berseri Sejarah Afrika, Terbitan Berkala Sejarah Afrika"},{"file":"Kelas 960-969.pdf","page":3,"raw_title":"960.05 Sejarah Afrika Utara mulai Tahun 2000"},{"file":"Kelas 960-969.pdf","page":3,"raw_title":"960.05 Sejarah Tunisia mulai Tahun 1956"}]'::jsonb,
            1,
            'majalah sejarah Afrika, jurnal sejarah Afrika, buletin sejarah Afrika masuk ke kelas ini.
sejarah Afrika Utara periode sekarang masuk ke kelas ini.
Tunisia
sejarah Tunisia periode sekarang masuk ke kelas ini.
Libya'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '960.07'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '960.07',
            'Pendidikan Sejarah Afrika, Pelatihan Sejarah Afrika',
            NULL,
            '960.07 Pendidikan Sejarah Afrika, Pelatihan Sejarah Afrika',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '960' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Afrika"}]'::jsonb,
            '[{"file":"Kelas 960-969.pdf","page":1,"raw_title":"960.07 Pendidikan Sejarah Afrika, Pelatihan Sejarah Afrika"}]'::jsonb,
            1,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '960.31'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '960.31',
            'Sejarah Afrika Periode Tahun 1885 - 1945',
            NULL,
            '960.31 Sejarah Afrika Periode Tahun 1885 - 1945',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '960' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Afrika"},{"type":"note","text":"sejarah Afrika abad 20 masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 960-969.pdf","page":2,"raw_title":"960.31 Sejarah Afrika Periode Tahun 1885 - 1945"}]'::jsonb,
            2,
            'sejarah Afrika abad 20 masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '960.32'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '960.32',
            'Sejarah Afrika Periode Tahun 1945 - 1999',
            NULL,
            '960.32 Sejarah Afrika Periode Tahun 1945 - 1999',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '960' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Afrika"}]'::jsonb,
            '[{"file":"Kelas 960-969.pdf","page":2,"raw_title":"960.32 Sejarah Afrika Periode Tahun 1945 - 1999"}]'::jsonb,
            2,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '960.33'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '960.33',
            'Sejarah Afrika mulai Tahun 2000',
            NULL,
            '960.33 Sejarah Afrika mulai Tahun 2000',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '960' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Afrika"},{"type":"note","text":"sejarah Afrika periode sekarang masuk ke kelas ini."},{"type":"note","text":"Tunisia dan Libya"}]'::jsonb,
            '[{"file":"Kelas 960-969.pdf","page":2,"raw_title":"960.33 Sejarah Afrika mulai Tahun 2000"}]'::jsonb,
            2,
            'sejarah Afrika periode sekarang masuk ke kelas ini.
Tunisia dan Libya'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '961'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '961',
            'Tunisia dan Libya, Afrika Utara',
            NULL,
            '961 Tunisia dan Libya, Afrika Utara',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '960' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Afrika"},{"type":"note","text":"sejarah Afrika Utara modern masuk ke kelas ini."},{"type":"exclusion_note","text":"Jangan digunakan untuk sejarah Tunisia saja; kelaskan di 961.1."},{"type":"exclusion_note","text":"Jangan digunakan untuk sejarah Libya saja; kelaskan di 961.2."}]'::jsonb,
            '[{"file":"Kelas 960-969.pdf","page":2,"raw_title":"961 Tunisia dan Libya, Afrika Utara"}]'::jsonb,
            2,
            'sejarah Afrika Utara modern masuk ke kelas ini.
Jangan digunakan untuk sejarah Tunisia saja; kelaskan di 961.1.
Jangan digunakan untuk sejarah Libya saja; kelaskan di 961.2.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '962'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '962',
            'Mesir dan Sudan',
            NULL,
            '962 Mesir dan Sudan',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '960' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Afrika"},{"type":"note","text":"sejarah Mesir dan Sudan atau sejarah Mesir saja masuk ke kelas ini."},{"type":"note","text":"Begitu juga sejarah Mesir modern."},{"type":"exclusion_note","text":"Jangan digunakan untuk sejarah Sudan saja; kelaskan di 962.4."}]'::jsonb,
            '[{"file":"Kelas 960-969.pdf","page":4,"raw_title":"962 Mesir dan Sudan"}]'::jsonb,
            4,
            'sejarah Mesir dan Sudan atau sejarah Mesir saja masuk ke kelas ini.
Begitu juga sejarah Mesir modern.
Jangan digunakan untuk sejarah Sudan saja; kelaskan di 962.4.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '963'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '963',
            'Ethiopia dan Eritrea',
            NULL,
            '963 Ethiopia dan Eritrea',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '960' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Afrika"},{"type":"note","text":"sejarah Ethiopia dan Eritrea atau sejarah Ethiopia saja masuk ke kelas ini. sejarah kawasan Tanduk Afrika masuk ke kelas ini."},{"type":"note","text":"Begitu juga sejarah Ethiopia modern."},{"type":"exclusion_note","text":"Jangan digunakan untuk sejarah Eritrea saja; kelaskan di 963.5."}]'::jsonb,
            '[{"file":"Kelas 960-969.pdf","page":5,"raw_title":"963 Ethiopia dan Eritrea"}]'::jsonb,
            5,
            'sejarah Ethiopia dan Eritrea atau sejarah Ethiopia saja masuk ke kelas ini. sejarah kawasan Tanduk Afrika masuk ke kelas ini.
Begitu juga sejarah Ethiopia modern.
Jangan digunakan untuk sejarah Eritrea saja; kelaskan di 963.5.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '964'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '964',
            'Maroko, Ceuta, Melilla, Sahara Barat, Kepulauan Kanari',
            NULL,
            '964 Maroko, Ceuta, Melilla, Sahara Barat, Kepulauan Kanari',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '960' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Afrika"},{"type":"note","text":"sejarah Maroko, Ceuta, Melilla, Sahara Barat, Kepulauan Kanari atau sejarah Maroko saja masuk ke kelas ini."},{"type":"note","text":"Begitu juga sejarah Maroko modern."},{"type":"exclusion_note","text":"Jangan digunakan untuk sejarah Sahara Barat saja; kelaskan di 964.8."},{"type":"exclusion_note","text":"Jangan digunakan untuk sejarah Kepulauan Kanari saja; kelaskan di 964.9."},{"type":"exclusion_note","text":"Jangan digunakan untuk sejarah Provinsi Sahara; kelaskan di 965.7."}]'::jsonb,
            '[{"file":"Kelas 960-969.pdf","page":7,"raw_title":"964 Maroko, Ceuta, Melilla, Sahara Barat, Kepulauan Kanari"}]'::jsonb,
            7,
            'sejarah Maroko, Ceuta, Melilla, Sahara Barat, Kepulauan Kanari atau sejarah Maroko saja masuk ke kelas ini.
Begitu juga sejarah Maroko modern.
Jangan digunakan untuk sejarah Sahara Barat saja; kelaskan di 964.8.
Jangan digunakan untuk sejarah Kepulauan Kanari saja; kelaskan di 964.9.
Jangan digunakan untuk sejarah Provinsi Sahara; kelaskan di 965.7.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '965'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '965',
            'Aljazair, Sejarah Aljazair Modern',
            NULL,
            '965 Aljazair, Sejarah Aljazair Modern',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '960' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Afrika"}]'::jsonb,
            '[{"file":"Kelas 960-969.pdf","page":9,"raw_title":"965 Aljazair, Sejarah Aljazair Modern"}]'::jsonb,
            9,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '966'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '966',
            'Afrika Barat dan Negara-negara Kepulauan Sekitarnya',
            NULL,
            '966 Afrika Barat dan Negara-negara Kepulauan Sekitarnya',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '960' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Afrika"},{"type":"note","text":"sejarah Afrika Barat masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 960-969.pdf","page":9,"raw_title":"966 Afrika Barat dan Negara-negara Kepulauan Sekitarnya"}]'::jsonb,
            9,
            'sejarah Afrika Barat masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '967'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '967',
            'Afrika Tengah dan Negara-negara Kepulauan Sekitarnya',
            NULL,
            '967 Afrika Tengah dan Negara-negara Kepulauan Sekitarnya',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '960' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Afrika"},{"type":"note","text":"sejarah Afrika Tengah, sejarah Afrika Sub-Sahara/Sahara bagian Selatan masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 960-969.pdf","page":17,"raw_title":"967 Afrika Tengah dan Negara-negara Kepulauan Sekitarnya"}]'::jsonb,
            17,
            'sejarah Afrika Tengah, sejarah Afrika Sub-Sahara/Sahara bagian Selatan masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '968'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '968',
            'Republik Afrika Selatan dan Negara-negara Afrika Selatan',
            NULL,
            '968 Republik Afrika Selatan dan Negara-negara Afrika Selatan',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '960' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Afrika"},{"type":"note","text":"sejarah Afrika Selatan, karya komprehensif tentang sejarah Republik Afrika Selatan masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 960-969.pdf","page":25,"raw_title":"968 Republik Afrika Selatan dan Negara-negara Afrika Selatan"}]'::jsonb,
            25,
            'sejarah Afrika Selatan, karya komprehensif tentang sejarah Republik Afrika Selatan masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '969'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '969',
            'Negara-negara Kepulauan di Samudra Hindia Bagian Selatan',
            NULL,
            '969 Negara-negara Kepulauan di Samudra Hindia Bagian Selatan',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '960' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Afrika"}]'::jsonb,
            '[{"file":"Kelas 960-969.pdf","page":30,"raw_title":"969 Negara-negara Kepulauan di Samudra Hindia Bagian Selatan"}]'::jsonb,
            30,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    RAISE NOTICE 'DDC 900–999 Tingkat 2–3 [901 … 969] Selesai: % baru dimasukkan, % dilewati.', v_inserted_count, v_skipped_count;
END $$;
