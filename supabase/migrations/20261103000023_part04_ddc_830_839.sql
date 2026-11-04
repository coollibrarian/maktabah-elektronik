-- ====================================================================
-- Maktabah Elektronik — DDC 830–839 (Kesusastraan Bahasa Jerman & Sastra Terkait) (Bagian 04 dari 11)
-- Total Entri: 21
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
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '830'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '830',
            'Kesusastraan Jerman dan Kesusastraan yang Berkaitan dengan Bahasa Jerman',
            NULL,
            '830 Kesusastraan Jerman dan Kesusastraan yang Berkaitan dengan Bahasa Jerman',
            2,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '800' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kesusastraan Jerman dan Kesusastraan yang Berkaitan dengan Bahasa Jerman"},{"type":"note","text":"Karya komprehensif tentang sastra Jerman masuk ke kelas ini."},{"type":"exclusion_note","text":"Jangan digunakan untuk karya komprehensif tentang bahasa dan sastra Jerman; kelaskan di nomor 430."}]'::jsonb,
            '[{"file":"Kelas 830-839.pdf","page":1,"raw_title":"830 Kesusastraan Jerman dan Kesusastraan yang Berkaitan dengan Bahasa Jerman"}]'::jsonb,
            1,
            'Karya komprehensif tentang sastra Jerman masuk ke kelas ini.
Jangan digunakan untuk karya komprehensif tentang bahasa dan sastra Jerman; kelaskan di nomor 430.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '830.1 - 830.9'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '830.1 - 830.9',
            'Subdivisi Standar dari Kesusastraan Jerman',
            NULL,
            '830.1 - 830.9 Subdivisi Standar dari Kesusastraan Jerman',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '830' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'number_range',
            'verified',
            'pending',
            TRUE,
            FALSE,
            '[{"type":"group_header","text":"Kesusastraan Jerman dan Kesusastraan yang Berkaitan dengan Bahasa Jerman"}]'::jsonb,
            '[{"file":"Kelas 830-839.pdf","page":1,"raw_title":"830.1 - 830.9 Subdivisi Standar dari Kesusastraan Jerman"}]'::jsonb,
            1,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '830.3'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '830.3',
            'Kamus Sastra Jerman, Ensiklopedia Sastra Jerman, Konkordans Sastra Jerman',
            NULL,
            '830.3 Kamus Sastra Jerman, Ensiklopedia Sastra Jerman, Konkordans Sastra Jerman',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '830' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kesusastraan Jerman dan Kesusastraan yang Berkaitan dengan Bahasa Jerman"}]'::jsonb,
            '[{"file":"Kelas 830-839.pdf","page":1,"raw_title":"830.3 Kamus Sastra Jerman, Ensiklopedia Sastra Jerman, Konkordans Sastra Jerman"}]'::jsonb,
            1,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '830.5'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '830.5',
            'Terbitan Berseri Sastra Inggris, Terbitan Berkala Sastra Inggris',
            NULL,
            '830.5 Terbitan Berseri Sastra Inggris, Terbitan Berkala Sastra Inggris',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '830' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kesusastraan Jerman dan Kesusastraan yang Berkaitan dengan Bahasa Jerman"},{"type":"note","text":"Majalah sastra Jerman, jurnal sastra Jerman, buletin sastra Jerman masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 830-839.pdf","page":1,"raw_title":"830.5 Terbitan Berseri Sastra Inggris, Terbitan Berkala Sastra Inggris"}]'::jsonb,
            1,
            'Majalah sastra Jerman, jurnal sastra Jerman, buletin sastra Jerman masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '830.7'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '830.7',
            'Pendidikan Sastra Jerman, Pelatihan Sastra Jerman',
            NULL,
            '830.7 Pendidikan Sastra Jerman, Pelatihan Sastra Jerman',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '830' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kesusastraan Jerman dan Kesusastraan yang Berkaitan dengan Bahasa Jerman"}]'::jsonb,
            '[{"file":"Kelas 830-839.pdf","page":1,"raw_title":"830.7 Pendidikan Sastra Jerman, Pelatihan Sastra Jerman"}]'::jsonb,
            1,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '830.9'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '830.9',
            'Sejarah Sastra Jerman',
            NULL,
            '830.9 Sejarah Sastra Jerman',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '830' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kesusastraan Jerman dan Kesusastraan yang Berkaitan dengan Bahasa Jerman"},{"type":"note","text":"Bentuk Khusus dari Kesusastraan Jerman"}]'::jsonb,
            '[{"file":"Kelas 830-839.pdf","page":1,"raw_title":"830.9 Sejarah Sastra Jerman"}]'::jsonb,
            1,
            'Bentuk Khusus dari Kesusastraan Jerman'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '839'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '839',
            'Kesusastraan Bahasa-bahasa Jermanik Lainnya',
            NULL,
            '839 Kesusastraan Bahasa-bahasa Jermanik Lainnya',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '830' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kesusastraan Jerman dan Kesusastraan yang Berkaitan dengan Bahasa Jerman"},{"type":"note","text":"Sastra Teutonic masuk ke kelas ini."},{"type":"exclusion_note","text":"Jangan digunakan untuk karya komprehensif tentang bahasa dan sastra Jermanik Lainnya; kelaskan di nomor 439."}]'::jsonb,
            '[{"file":"Kelas 830-839.pdf","page":2,"raw_title":"839 Kesusastraan Bahasa-bahasa Jermanik Lainnya"}]'::jsonb,
            2,
            'Sastra Teutonic masuk ke kelas ini.
Jangan digunakan untuk karya komprehensif tentang bahasa dan sastra Jermanik Lainnya; kelaskan di nomor 439.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '830.72'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '830.72',
            'Riset Penelitian Sastra Jerman',
            NULL,
            '830.72 Riset Penelitian Sastra Jerman',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '830.7' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kesusastraan Jerman dan Kesusastraan yang Berkaitan dengan Bahasa Jerman"}]'::jsonb,
            '[{"file":"Kelas 830-839.pdf","page":1,"raw_title":"830.72 Riset Penelitian Sastra Jerman"}]'::jsonb,
            1,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '839.1'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '839.1',
            'Kesusastraan Yiddish',
            NULL,
            '839.1 Kesusastraan Yiddish',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '839' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kesusastraan Jerman dan Kesusastraan yang Berkaitan dengan Bahasa Jerman"},{"type":"note","text":"Karya komprehensif tentang sastra Yiddish masuk ke kelas ini."},{"type":"note","text":"Tambahkan pada nomor dasar 839.1 notasi dari Tabel 3 ."},{"type":"example","text":"Contoh: puisi Yiddish 839.11, drama Yiddish 839.12, fiksi Yidish 839.13, esai Yidish 839.14, pidato Yidish 839.15, surat-surat Yidish"},{"type":"note","text":"839.16, humor dan satire Yidish 839.17, aneka ragam karya tulis Yidish 839.18."},{"type":"exclusion_note","text":"Jangan digunakan untuk karya komprehensif tentang bahasa dan sastra Yiddish; kelaskan di nomor 439.1."}]'::jsonb,
            '[{"file":"Kelas 830-839.pdf","page":2,"raw_title":"839.1 Kesusastraan Yiddish"}]'::jsonb,
            2,
            'Karya komprehensif tentang sastra Yiddish masuk ke kelas ini.
Tambahkan pada nomor dasar 839.1 notasi dari Tabel 3 .
Contoh: puisi Yiddish 839.11, drama Yiddish 839.12, fiksi Yidish 839.13, esai Yidish 839.14, pidato Yidish 839.15, surat-surat Yidish
839.16, humor dan satire Yidish 839.17, aneka ragam karya tulis Yidish 839.18.
Jangan digunakan untuk karya komprehensif tentang bahasa dan sastra Yiddish; kelaskan di nomor 439.1.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '839.2'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '839.2',
            'Kesusastraan Frisia',
            NULL,
            '839.2 Kesusastraan Frisia',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '839' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kesusastraan Jerman dan Kesusastraan yang Berkaitan dengan Bahasa Jerman"},{"type":"note","text":"Karya komprehensif tentang sastra Frisia masuk ke kelas ini."},{"type":"note","text":"Tambahkan pada nomor dasar 839.2 notasi dari Tabel 3 ."},{"type":"example","text":"Contoh: puisi Frisia 839.21, drama Frisia 839.22, fiksi Frisia 839.23, esai Frisia 839.24, pidato Frisia 839.25, surat-surat Frisia 839.26,"},{"type":"note","text":"humor dan satire Frisia 839.27, aneka ragam karya tulis Frisia 839.28."},{"type":"exclusion_note","text":"Jangan digunakan untuk karya komprehensif tentang bahasa dan sastra Frisia; kelaskan di nomor 439.2."}]'::jsonb,
            '[{"file":"Kelas 830-839.pdf","page":3,"raw_title":"839.2 Kesusastraan Frisia"}]'::jsonb,
            3,
            'Karya komprehensif tentang sastra Frisia masuk ke kelas ini.
Tambahkan pada nomor dasar 839.2 notasi dari Tabel 3 .
Contoh: puisi Frisia 839.21, drama Frisia 839.22, fiksi Frisia 839.23, esai Frisia 839.24, pidato Frisia 839.25, surat-surat Frisia 839.26,
humor dan satire Frisia 839.27, aneka ragam karya tulis Frisia 839.28.
Jangan digunakan untuk karya komprehensif tentang bahasa dan sastra Frisia; kelaskan di nomor 439.2.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '839.4'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '839.4',
            'Kesusastraan Jerman Tua, Kesusastraan Plattdeutsch',
            NULL,
            '839.4 Kesusastraan Jerman Tua, Kesusastraan Plattdeutsch',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '839' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kesusastraan Jerman dan Kesusastraan yang Berkaitan dengan Bahasa Jerman"},{"type":"note","text":"Karya komprehensif tentang sastra Plattdeutsh masuk ke kelas ini."},{"type":"note","text":"Tambahkan nomor dasar berdasarkan instruksi seperti pada nomor 420 - 490."}]'::jsonb,
            '[{"file":"Kelas 830-839.pdf","page":3,"raw_title":"839.4 Kesusastraan Jerman Tua, Kesusastraan Plattdeutsch"}]'::jsonb,
            3,
            'Karya komprehensif tentang sastra Plattdeutsh masuk ke kelas ini.
Tambahkan nomor dasar berdasarkan instruksi seperti pada nomor 420 - 490.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '839.5'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '839.5',
            'Kesusastraan Nordik, Kesusastraan Skandinavia',
            NULL,
            '839.5 Kesusastraan Nordik, Kesusastraan Skandinavia',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '839' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kesusastraan Jerman dan Kesusastraan yang Berkaitan dengan Bahasa Jerman"},{"type":"note","text":"Tambahkan pada nomor dasar berdasarkan instruksi seperti pada nomor 420 - 490."},{"type":"note","text":"Karya komprehensif bahasa-bahasa Skandinavia masuk ke kelas ini."},{"type":"note","text":"Karya komprehensif tentang bahasa dan sastra Nordik, karya komprehensif tentang bahasa dan sastra Skandinavia masuk ke kelas ini."},{"type":"note","text":"Begitu juga Proto-Nordik."},{"type":"example","text":"Contoh: etimologi bahasa Nordik 439.52."}]'::jsonb,
            '[{"file":"Kelas 830-839.pdf","page":3,"raw_title":"839.5 Kesusastraan Nordik, Kesusastraan Skandinavia"}]'::jsonb,
            3,
            'Tambahkan pada nomor dasar berdasarkan instruksi seperti pada nomor 420 - 490.
Karya komprehensif bahasa-bahasa Skandinavia masuk ke kelas ini.
Karya komprehensif tentang bahasa dan sastra Nordik, karya komprehensif tentang bahasa dan sastra Skandinavia masuk ke kelas ini.
Begitu juga Proto-Nordik.
Contoh: etimologi bahasa Nordik 439.52.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '839.7'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '839.7',
            'Kesusastraan Swedia',
            NULL,
            '839.7 Kesusastraan Swedia',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '839' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kesusastraan Jerman dan Kesusastraan yang Berkaitan dengan Bahasa Jerman"},{"type":"note","text":"Karya komprehensif tentang sastra Swedia masuk ke kelas ini."},{"type":"note","text":"Tambahkan pada nomor dasar berdasarkan instruksi seperti pada nomor 420 - 490."},{"type":"example","text":"Contoh: tata bahasa bahasa Swedia 439.75."}]'::jsonb,
            '[{"file":"Kelas 830-839.pdf","page":4,"raw_title":"839.7 Kesusastraan Swedia"}]'::jsonb,
            4,
            'Karya komprehensif tentang sastra Swedia masuk ke kelas ini.
Tambahkan pada nomor dasar berdasarkan instruksi seperti pada nomor 420 - 490.
Contoh: tata bahasa bahasa Swedia 439.75.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '839.9'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '839.9',
            'Kesusastraan Jerman Timur',
            NULL,
            '839.9 Kesusastraan Jerman Timur',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '839' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kesusastraan Jerman dan Kesusastraan yang Berkaitan dengan Bahasa Jerman"},{"type":"note","text":"Karya komprehensif tentang sastra Jerman Timur masuk ke kelas ini."},{"type":"note","text":"Tambahkan pada nomor dasar berdasarkan instruksi seperti pada nomor 420 - 490."},{"type":"note","text":"Burgundian, bahasa Gothic, bahasa Vandalic masuk ke kelas ini."},{"type":"note","text":"*Keterangan: tambahkan nomor dasar masing-masing berdasarkan instruksi seperti pada nomor 420 - 490."}]'::jsonb,
            '[{"file":"Kelas 830-839.pdf","page":5,"raw_title":"839.9 Kesusastraan Jerman Timur"}]'::jsonb,
            5,
            'Karya komprehensif tentang sastra Jerman Timur masuk ke kelas ini.
Tambahkan pada nomor dasar berdasarkan instruksi seperti pada nomor 420 - 490.
Burgundian, bahasa Gothic, bahasa Vandalic masuk ke kelas ini.
*Keterangan: tambahkan nomor dasar masing-masing berdasarkan instruksi seperti pada nomor 420 - 490.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '839.31'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '839.31',
            'Kesusastraan Belanda',
            NULL,
            '839.31 Kesusastraan Belanda',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '839' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kesusastraan Jerman dan Kesusastraan yang Berkaitan dengan Bahasa Jerman"},{"type":"note","text":"Karya komprehensif tentang sastra Belanda masuk ke kelas ini."},{"type":"note","text":"Tambahkan nomor dasar berdasarkan instruksi seperti pada nomor 420 - 490."},{"type":"example","text":"Contoh: pelafalan dan lafal dalam bahasa Belanda 439.3115; etimologi bahasa Belanda 439.312; kamus bahasa Belanda 439.313; tata"},{"type":"note","text":"bahasa Belanda 439.315; percakapan dengan bahasa Belanda 439.318, dan lain-lain."}]'::jsonb,
            '[{"file":"Kelas 830-839.pdf","page":3,"raw_title":"839.31 Kesusastraan Belanda"}]'::jsonb,
            3,
            'Karya komprehensif tentang sastra Belanda masuk ke kelas ini.
Tambahkan nomor dasar berdasarkan instruksi seperti pada nomor 420 - 490.
Contoh: pelafalan dan lafal dalam bahasa Belanda 439.3115; etimologi bahasa Belanda 439.312; kamus bahasa Belanda 439.313; tata
bahasa Belanda 439.315; percakapan dengan bahasa Belanda 439.318, dan lain-lain.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '839.36'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '839.36',
            'Kesusastraan Afrikaan',
            NULL,
            '839.36 Kesusastraan Afrikaan',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '839' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kesusastraan Jerman dan Kesusastraan yang Berkaitan dengan Bahasa Jerman"},{"type":"note","text":"Sastra Belanda-Afrika Selatan masuk ke kelas ini."},{"type":"note","text":"Tambahkan pada nomor dasar berdasarkan instruksi seperti pada nomor 420 - 490."}]'::jsonb,
            '[{"file":"Kelas 830-839.pdf","page":3,"raw_title":"839.36 Kesusastraan Afrikaan"}]'::jsonb,
            3,
            'Sastra Belanda-Afrika Selatan masuk ke kelas ini.
Tambahkan pada nomor dasar berdasarkan instruksi seperti pada nomor 420 - 490.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '839.61'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '839.61',
            'Kesusastraan Norse Tua, Kesusastraan Islandia Kuno',
            NULL,
            '839.61 Kesusastraan Norse Tua, Kesusastraan Islandia Kuno',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '839' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kesusastraan Jerman dan Kesusastraan yang Berkaitan dengan Bahasa Jerman"},{"type":"note","text":"Karya komprehensif tentang sastra Islandia Kuno masuk ke kelas ini."},{"type":"note","text":"Tambahkan pada nomor dasar berdasarkan instruksi seperti pada nomor 420 - 490."}]'::jsonb,
            '[{"file":"Kelas 830-839.pdf","page":4,"raw_title":"839.61 Kesusastraan Norse Tua, Kesusastraan Islandia Kuno"}]'::jsonb,
            4,
            'Karya komprehensif tentang sastra Islandia Kuno masuk ke kelas ini.
Tambahkan pada nomor dasar berdasarkan instruksi seperti pada nomor 420 - 490.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '839.69'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '839.69',
            'Kesusastraan Islandia',
            NULL,
            '839.69 Kesusastraan Islandia',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '839' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kesusastraan Jerman dan Kesusastraan yang Berkaitan dengan Bahasa Jerman"},{"type":"note","text":"Karya komprehensif tentang sastra Islandia masuk ke kelas ini."},{"type":"note","text":"Tambahkan pada nomor dasar berdasarkan instruksi seperti pada nomor 420 - 490."}]'::jsonb,
            '[{"file":"Kelas 830-839.pdf","page":4,"raw_title":"839.69 Kesusastraan Islandia"}]'::jsonb,
            4,
            'Karya komprehensif tentang sastra Islandia masuk ke kelas ini.
Tambahkan pada nomor dasar berdasarkan instruksi seperti pada nomor 420 - 490.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '839.81'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '839.81',
            'Kesusastraan Denmark',
            NULL,
            '839.81 Kesusastraan Denmark',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '839' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kesusastraan Jerman dan Kesusastraan yang Berkaitan dengan Bahasa Jerman"},{"type":"note","text":"Karya komprehensif tentang sastra Denmark masuk ke kelas ini."},{"type":"note","text":"Tambahkan pada nomor dasar berdasarkan instruksi seperti pada nomor 420 - 490."},{"type":"example","text":"Contoh: sejarah bahasa Denmark 439.817."}]'::jsonb,
            '[{"file":"Kelas 830-839.pdf","page":4,"raw_title":"839.81 Kesusastraan Denmark"}]'::jsonb,
            4,
            'Karya komprehensif tentang sastra Denmark masuk ke kelas ini.
Tambahkan pada nomor dasar berdasarkan instruksi seperti pada nomor 420 - 490.
Contoh: sejarah bahasa Denmark 439.817.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '839.82'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '839.82',
            'Kesusastraan Norwegia',
            NULL,
            '839.82 Kesusastraan Norwegia',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '839' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kesusastraan Jerman dan Kesusastraan yang Berkaitan dengan Bahasa Jerman"},{"type":"note","text":"Karya komprehensif tentang sastra Norwegia masuk ke kelas ini."},{"type":"note","text":"Tambahkan pada nomor dasar berdasarkan instruksi seperti pada nomor 420 - 490."},{"type":"example","text":"Contoh: fonologi bahasa Norwegia 439.8215."}]'::jsonb,
            '[{"file":"Kelas 830-839.pdf","page":4,"raw_title":"839.82 Kesusastraan Norwegia"}]'::jsonb,
            4,
            'Karya komprehensif tentang sastra Norwegia masuk ke kelas ini.
Tambahkan pada nomor dasar berdasarkan instruksi seperti pada nomor 420 - 490.
Contoh: fonologi bahasa Norwegia 439.8215.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '839.699'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '839.699',
            'Kesusastraan Faroe',
            NULL,
            '839.699 Kesusastraan Faroe',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '839.69' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kesusastraan Jerman dan Kesusastraan yang Berkaitan dengan Bahasa Jerman"},{"type":"note","text":"Karya komprehensif tentang sastra Faroe masuk ke kelas ini."},{"type":"note","text":"Tambahkan pada nomor dasar berdasarkan instruksi seperti pada nomor 420 - 490."}]'::jsonb,
            '[{"file":"Kelas 830-839.pdf","page":4,"raw_title":"839.699 Kesusastraan Faroe"}]'::jsonb,
            4,
            'Karya komprehensif tentang sastra Faroe masuk ke kelas ini.
Tambahkan pada nomor dasar berdasarkan instruksi seperti pada nomor 420 - 490.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    RAISE NOTICE 'DDC 830–839 (Kesusastraan Bahasa Jerman & Sastra Terkait) Selesai: % baru dimasukkan, % dilewati.', v_inserted_count, v_skipped_count;
END $$;
