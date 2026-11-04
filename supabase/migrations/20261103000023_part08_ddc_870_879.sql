-- ====================================================================
-- Maktabah Elektronik — DDC 870–879 (Kesusastraan Bahasa Latin & Bahasa Italik Terkait) (Bagian 08 dari 11)
-- Total Entri: 18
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
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '870'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '870',
            'Kesusastraan Latin',
            NULL,
            '870 Kesusastraan Latin',
            2,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '800' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kesusastraan Latin"},{"type":"note","text":"Karya komprehensif tentang sastra Latin, karya komprehensif tentang sastra Italic Latin masuk ke kelas ini."},{"type":"exclusion_note","text":"Jangan digunakan untuk karya komprehensif tentang bahasa dan sastra Latin; kelaskan di nomor 470."}]'::jsonb,
            '[{"file":"Kelas 870-879.pdf","page":1,"raw_title":"870 Kesusastraan Latin"}]'::jsonb,
            1,
            'Karya komprehensif tentang sastra Latin, karya komprehensif tentang sastra Italic Latin masuk ke kelas ini.
Jangan digunakan untuk karya komprehensif tentang bahasa dan sastra Latin; kelaskan di nomor 470.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '879.4'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '879.4',
            'Kesusastraan Falisca, Lanuvia, Praenestia, Venetic',
            NULL,
            '879.4 Kesusastraan Falisca, Lanuvia, Praenestia, Venetic',
            2,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '800' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kesusastraan Latin"},{"type":"note","text":"Karya komprehensif tentang sastra Falisca, Lanuvia, Praenestia, Venetic masuk ke kelas ini."},{"type":"note","text":"Tambahkan pada nomor dasar 879.4 notasi dari Tabel 3 ."},{"type":"example","text":"Contoh: puisi Falisca, Lanuvia, Praenestia, Venetic 879.41; drama Falisca, Lanuvia, Praenestia, Venetic 879.42; fiksi Falisca, Lanuvia,"},{"type":"note","text":"Praenestia, Venetic 879.43; esai Falisca, Lanuvia, Praenestia, Venetic 879.44; pidato Falisca, Lanuvia, Praenestia, Venetic 879.45;"},{"type":"note","text":"surat-surat Falisca, Lanuvia, Praenestia, Venetic 879.46; humor dan satire Falisca, Lanuvia, Praenestia, Venetic 879.47; aneka ragam"},{"type":"note","text":"karya tulis Falisca, Lanuvia, Praenestia, Venetic 879.48."},{"type":"exclusion_note","text":"Jangan digunakan untuk karya komprehensif tentang bahasa dan sastra Falisca, Lanuvia, Praenestia, Venetic; kelaskan di nomor"},{"type":"note","text":"479.4."}]'::jsonb,
            '[{"file":"Kelas 870-879.pdf","page":2,"raw_title":"879.4 Kesusastraan Falisca, Lanuvia, Praenestia, Venetic"}]'::jsonb,
            2,
            'Karya komprehensif tentang sastra Falisca, Lanuvia, Praenestia, Venetic masuk ke kelas ini.
Tambahkan pada nomor dasar 879.4 notasi dari Tabel 3 .
Contoh: puisi Falisca, Lanuvia, Praenestia, Venetic 879.41; drama Falisca, Lanuvia, Praenestia, Venetic 879.42; fiksi Falisca, Lanuvia,
Praenestia, Venetic 879.43; esai Falisca, Lanuvia, Praenestia, Venetic 879.44; pidato Falisca, Lanuvia, Praenestia, Venetic 879.45;
surat-surat Falisca, Lanuvia, Praenestia, Venetic 879.46; humor dan satire Falisca, Lanuvia, Praenestia, Venetic 879.47; aneka ragam
karya tulis Falisca, Lanuvia, Praenestia, Venetic 879.48.
Jangan digunakan untuk karya komprehensif tentang bahasa dan sastra Falisca, Lanuvia, Praenestia, Venetic; kelaskan di nomor
479.4.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '879.7'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '879.7',
            'Kesusastraan Sabellia',
            NULL,
            '879.7 Kesusastraan Sabellia',
            2,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '800' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kesusastraan Latin"},{"type":"note","text":"Karya komprehensif tentang sastra Sabellia masuk ke kelas ini."},{"type":"note","text":"Tambahkan pada nomor dasar 879.7 notasi dari Tabel 3 ."},{"type":"example","text":"Contoh: puisi Sabellia 879.71, drama Sabellia 879.72, fiksi Sabellia 879.73, esai Sabellia 879.74, pidato Sabellia 879.75, surat-surat"},{"type":"note","text":"Sabellia 879.76, humor dan satire Sabellia 879.77, aneka ragam karya tulis Sabellia 879.78."},{"type":"exclusion_note","text":"Jangan digunakan untuk karya komprehensif tentang bahasa dan sastra Sabellia; kelaskan di nomor 479.7."}]'::jsonb,
            '[{"file":"Kelas 870-879.pdf","page":3,"raw_title":"879.7 Kesusastraan Sabellia"}]'::jsonb,
            3,
            'Karya komprehensif tentang sastra Sabellia masuk ke kelas ini.
Tambahkan pada nomor dasar 879.7 notasi dari Tabel 3 .
Contoh: puisi Sabellia 879.71, drama Sabellia 879.72, fiksi Sabellia 879.73, esai Sabellia 879.74, pidato Sabellia 879.75, surat-surat
Sabellia 879.76, humor dan satire Sabellia 879.77, aneka ragam karya tulis Sabellia 879.78.
Jangan digunakan untuk karya komprehensif tentang bahasa dan sastra Sabellia; kelaskan di nomor 479.7.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '879.9'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '879.9',
            'Kesusastraan Osco-Umbria',
            NULL,
            '879.9 Kesusastraan Osco-Umbria',
            2,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '800' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kesusastraan Latin"},{"type":"note","text":"Karya komprehensif tentang sastra Osco-Umbria masuk ke kelas ini."},{"type":"note","text":"Tambahkan pada nomor dasar 879.9 notasi dari Tabel 3 ."},{"type":"example","text":"Contoh: puisi Osco-Umbria 879.91, drama Osco-Umbria 879.92, fiksi Osco-Umbria 879.93, esai Osco-Umbria 879.94, pidato Osco-"},{"type":"note","text":"Umbria 879.95, surat-surat Osco-Umbria 879.96, humor dan satire Osco-Umbria 879.97, aneka ragam karya tulis Osco-Umbria 879.98."},{"type":"exclusion_note","text":"Jangan digunakan untuk karya komprehensif tentang bahasa dan sastra Osco-Umbria; kelaskan di nomor 479.9."}]'::jsonb,
            '[{"file":"Kelas 870-879.pdf","page":3,"raw_title":"879.9 Kesusastraan Osco-Umbria"}]'::jsonb,
            3,
            'Karya komprehensif tentang sastra Osco-Umbria masuk ke kelas ini.
Tambahkan pada nomor dasar 879.9 notasi dari Tabel 3 .
Contoh: puisi Osco-Umbria 879.91, drama Osco-Umbria 879.92, fiksi Osco-Umbria 879.93, esai Osco-Umbria 879.94, pidato Osco-
Umbria 879.95, surat-surat Osco-Umbria 879.96, humor dan satire Osco-Umbria 879.97, aneka ragam karya tulis Osco-Umbria 879.98.
Jangan digunakan untuk karya komprehensif tentang bahasa dan sastra Osco-Umbria; kelaskan di nomor 479.9.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '870.1 - 870.9'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '870.1 - 870.9',
            'Subdivisi Standar dari Kesusastraan Latin',
            NULL,
            '870.1 - 870.9 Subdivisi Standar dari Kesusastraan Latin',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '870' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'number_range',
            'verified',
            'pending',
            TRUE,
            FALSE,
            '[{"type":"group_header","text":"Kesusastraan Latin"}]'::jsonb,
            '[{"file":"Kelas 870-879.pdf","page":1,"raw_title":"870.1 - 870.9 Subdivisi Standar dari Kesusastraan Latin"}]'::jsonb,
            1,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '870.3'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '870.3',
            'Kamus Sastra Latin, Ensiklopedia Sastra Latin, Konkordans Sastra Latin',
            NULL,
            '870.3 Kamus Sastra Latin, Ensiklopedia Sastra Latin, Konkordans Sastra Latin',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '870' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kesusastraan Latin"}]'::jsonb,
            '[{"file":"Kelas 870-879.pdf","page":1,"raw_title":"870.3 Kamus Sastra Latin, Ensiklopedia Sastra Latin, Konkordans Sastra Latin"}]'::jsonb,
            1,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '870.5'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '870.5',
            'Terbitan Berseri Sastra Latin, Terbitan Berkala Sastra Latin',
            NULL,
            '870.5 Terbitan Berseri Sastra Latin, Terbitan Berkala Sastra Latin',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '870' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kesusastraan Latin"},{"type":"note","text":"Majalah sastra Latin, jurnal sastra Latin, buletin sastra Latin masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 870-879.pdf","page":1,"raw_title":"870.5 Terbitan Berseri Sastra Latin, Terbitan Berkala Sastra Latin"}]'::jsonb,
            1,
            'Majalah sastra Latin, jurnal sastra Latin, buletin sastra Latin masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '870.7'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '870.7',
            'Pendidikan Sastra Latin, Pelatihan Sastra Latin',
            NULL,
            '870.7 Pendidikan Sastra Latin, Pelatihan Sastra Latin',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '870' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kesusastraan Latin"}]'::jsonb,
            '[{"file":"Kelas 870-879.pdf","page":1,"raw_title":"870.7 Pendidikan Sastra Latin, Pelatihan Sastra Latin"}]'::jsonb,
            1,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '870.9'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '870.9',
            'Sejarah Sastra Latin',
            NULL,
            '870.9 Sejarah Sastra Latin',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '870' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kesusastraan Latin"},{"type":"note","text":"Bentuk Khusus dari Kesusastraan Latin"}]'::jsonb,
            '[{"file":"Kelas 870-879.pdf","page":1,"raw_title":"870.9 Sejarah Sastra Latin"}]'::jsonb,
            1,
            'Bentuk Khusus dari Kesusastraan Latin'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '871'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '871',
            'Puisi Latin',
            NULL,
            '871 Puisi Latin',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '870' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kesusastraan Latin"}]'::jsonb,
            '[{"file":"Kelas 870-879.pdf","page":2,"raw_title":"871 Puisi Latin"}]'::jsonb,
            2,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '872'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '872',
            'Drama Latin, Sandiwara Latin',
            NULL,
            '872 Drama Latin, Sandiwara Latin',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '870' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kesusastraan Latin"}]'::jsonb,
            '[{"file":"Kelas 870-879.pdf","page":2,"raw_title":"872 Drama Latin, Sandiwara Latin"}]'::jsonb,
            2,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '873'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '873',
            'Fiksi Latin, Prosa Latin',
            NULL,
            '873 Fiksi Latin, Prosa Latin',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '870' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kesusastraan Latin"},{"type":"note","text":"Novel Latin masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 870-879.pdf","page":2,"raw_title":"873 Fiksi Latin, Prosa Latin"}]'::jsonb,
            2,
            'Novel Latin masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '874'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '874',
            'Esai Latin',
            NULL,
            '874 Esai Latin',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '870' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kesusastraan Latin"}]'::jsonb,
            '[{"file":"Kelas 870-879.pdf","page":2,"raw_title":"874 Esai Latin"}]'::jsonb,
            2,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '875'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '875',
            'Pidato Latin, Wacana Latin',
            NULL,
            '875 Pidato Latin, Wacana Latin',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '870' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kesusastraan Latin"}]'::jsonb,
            '[{"file":"Kelas 870-879.pdf","page":2,"raw_title":"875 Pidato Latin, Wacana Latin"}]'::jsonb,
            2,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '876'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '876',
            'Surat-surat Latin',
            NULL,
            '876 Surat-surat Latin',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '870' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kesusastraan Latin"}]'::jsonb,
            '[{"file":"Kelas 870-879.pdf","page":2,"raw_title":"876 Surat-surat Latin"}]'::jsonb,
            2,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '877'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '877',
            'Humor dan Satire Latin',
            NULL,
            '877 Humor dan Satire Latin',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '870' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kesusastraan Latin"}]'::jsonb,
            '[{"file":"Kelas 870-879.pdf","page":2,"raw_title":"877 Humor dan Satire Latin"}]'::jsonb,
            2,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '878'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '878',
            'Aneka Ragam Karya Tulis Latin',
            NULL,
            '878 Aneka Ragam Karya Tulis Latin',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '870' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kesusastraan Latin"},{"type":"note","text":"Kesusastraan Italic Lainnya"}]'::jsonb,
            '[{"file":"Kelas 870-879.pdf","page":2,"raw_title":"878 Aneka Ragam Karya Tulis Latin"}]'::jsonb,
            2,
            'Kesusastraan Italic Lainnya'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '870.72'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '870.72',
            'Riset Penelitian Sastra Latin',
            NULL,
            '870.72 Riset Penelitian Sastra Latin',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '870.7' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kesusastraan Latin"}]'::jsonb,
            '[{"file":"Kelas 870-879.pdf","page":1,"raw_title":"870.72 Riset Penelitian Sastra Latin"}]'::jsonb,
            1,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    RAISE NOTICE 'DDC 870–879 (Kesusastraan Bahasa Latin & Bahasa Italik Terkait) Selesai: % baru dimasukkan, % dilewati.', v_inserted_count, v_skipped_count;
END $$;
