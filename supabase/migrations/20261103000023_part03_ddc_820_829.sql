-- ====================================================================
-- Maktabah Elektronik — DDC 820–829 (Kesusastraan Inggris & Inggris Kuno / Anglo-Saxon) (Bagian 03 dari 11)
-- Total Entri: 35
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
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '820'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '820',
            'Kesusastraan Inggris',
            NULL,
            '820 Kesusastraan Inggris',
            2,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '800' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kesusastraan Inggris"},{"type":"note","text":"Karya komprehensif tentang sastra Inggris masuk ke kelas ini."},{"type":"note","text":"Berdasarkan Jadwal DDC Edisi 23 Volume 3 halaman 799 kelaskan di sini untuk sastra dari negara-negara berbahasa Inggris seperti"},{"type":"note","text":"Afrika Selatan, Australia, India, Irlandia, Selandia Baru, Singapura, Skotlandia, Wales, dan lain-lain dengan diberi inisial sesuai asal"},{"type":"note","text":"negara masing-masing."},{"type":"example","text":"Contoh: sastra Afrika Selatan berbahasa Inggris SA820, sastra Australia berbahasa Inggris A820, sastra India berbahasa Inggris In820,"},{"type":"note","text":"sastra Irlandia berbahasa Inggris Ir820, sastra Selandia Baru berbahasa Inggris NZ820, sastra Skotlandia berbahasa Inggris S820,"},{"type":"note","text":"sastra Wales berbahasa Inggris W820, dan lain-lain."},{"type":"note","text":"Nomor opsional: gunakan mulai 828.99 untuk sastra dari negara-negara berbahasa Inggris lainnya."},{"type":"note","text":"Tambahkan notasi dari Tabel 3 sesuai keperluan."},{"type":"example","text":"Contoh: puisi Australia berbahasa Inggris A821, drama Austalia berbahasa Inggris A822, fiksi Australia berbahasa Inggris A823."},{"type":"exclusion_note","text":"Jangan digunakan untuk karya komprehensif tentang bahasa dan sastra Inggris; kelaskan di nomor 420."}]'::jsonb,
            '[{"file":"Kelas 820-829.pdf","page":1,"raw_title":"820 Kesusastraan Inggris"}]'::jsonb,
            1,
            'Karya komprehensif tentang sastra Inggris masuk ke kelas ini.
Berdasarkan Jadwal DDC Edisi 23 Volume 3 halaman 799 kelaskan di sini untuk sastra dari negara-negara berbahasa Inggris seperti
Afrika Selatan, Australia, India, Irlandia, Selandia Baru, Singapura, Skotlandia, Wales, dan lain-lain dengan diberi inisial sesuai asal
negara masing-masing.
Contoh: sastra Afrika Selatan berbahasa Inggris SA820, sastra Australia berbahasa Inggris A820, sastra India berbahasa Inggris In820,
sastra Irlandia berbahasa Inggris Ir820, sastra Selandia Baru berbahasa Inggris NZ820, sastra Skotlandia berbahasa Inggris S820,
sastra Wales berbahasa Inggris W820, dan lain-lain.
Nomor opsional: gunakan mulai 828.99 untuk sastra dari negara-negara berbahasa Inggris lainnya.
Tambahkan notasi dari Tabel 3 sesuai keperluan.
Contoh: puisi Australia berbahasa Inggris A821, drama Austalia berbahasa Inggris A822, fiksi Australia berbahasa Inggris A823.
Jangan digunakan untuk karya komprehensif tentang bahasa dan sastra Inggris; kelaskan di nomor 420.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '820.1 - 820.9'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '820.1 - 820.9',
            'Subdivisi Standar dari Kesusastraan Inggris',
            NULL,
            '820.1 - 820.9 Subdivisi Standar dari Kesusastraan Inggris',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '820' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'number_range',
            'verified',
            'pending',
            TRUE,
            FALSE,
            '[{"type":"group_header","text":"Kesusastraan Inggris"}]'::jsonb,
            '[{"file":"Kelas 820-829.pdf","page":1,"raw_title":"820.1 - 820.9 Subdivisi Standar dari Kesusastraan Inggris"}]'::jsonb,
            1,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '820.3'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '820.3',
            'Kamus Sastra Inggris, Ensiklopedia Sastra Inggris, Konkordans Sastra Inggris',
            NULL,
            '820.3 Kamus Sastra Inggris, Ensiklopedia Sastra Inggris, Konkordans Sastra Inggris',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '820' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kesusastraan Inggris"}]'::jsonb,
            '[{"file":"Kelas 820-829.pdf","page":1,"raw_title":"820.3 Kamus Sastra Inggris, Ensiklopedia Sastra Inggris, Konkordans Sastra Inggris"}]'::jsonb,
            1,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '820.5'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '820.5',
            'Terbitan Berseri Sastra Inggris, Terbitan Berkala Sastra Inggris',
            NULL,
            '820.5 Terbitan Berseri Sastra Inggris, Terbitan Berkala Sastra Inggris',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '820' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kesusastraan Inggris"},{"type":"note","text":"Majalah sastra Inggris, jurnal sastra Inggris, buletin sastra Inggris masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 820-829.pdf","page":1,"raw_title":"820.5 Terbitan Berseri Sastra Inggris, Terbitan Berkala Sastra Inggris"}]'::jsonb,
            1,
            'Majalah sastra Inggris, jurnal sastra Inggris, buletin sastra Inggris masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '820.7'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '820.7',
            'Pendidikan Sastra Inggris, Pelatihan Sastra Inggris',
            NULL,
            '820.7 Pendidikan Sastra Inggris, Pelatihan Sastra Inggris',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '820' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kesusastraan Inggris"}]'::jsonb,
            '[{"file":"Kelas 820-829.pdf","page":2,"raw_title":"820.7 Pendidikan Sastra Inggris, Pelatihan Sastra Inggris"}]'::jsonb,
            2,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '820.9'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '820.9',
            'Sejarah Sastra Inggris',
            NULL,
            '820.9 Sejarah Sastra Inggris',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '820' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kesusastraan Inggris"},{"type":"note","text":"Bentuk Khusus dari Kesusastraan Inggris"}]'::jsonb,
            '[{"file":"Kelas 820-829.pdf","page":2,"raw_title":"820.9 Sejarah Sastra Inggris"}]'::jsonb,
            2,
            'Bentuk Khusus dari Kesusastraan Inggris'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '821'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '821',
            'Puisi Inggris',
            NULL,
            '821 Puisi Inggris',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '820' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kesusastraan Inggris"},{"type":"note","text":"Puisi karya William Shakespeare masuk ke kelas ini."},{"type":"example","text":"Contoh: Venus and Adonis, Sonnets."},{"type":"group_header","text":"Kesusastraan Jerman dan Kesusastraan yang Berkaitan dengan Bahasa Jerman"}]'::jsonb,
            '[{"file":"Kelas 820-829.pdf","page":2,"raw_title":"821 Puisi Inggris"},{"file":"Kelas 830-839.pdf","page":2,"raw_title":"821 Puisi Jerman"}]'::jsonb,
            2,
            'Puisi karya William Shakespeare masuk ke kelas ini.
Contoh: Venus and Adonis, Sonnets.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '822'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '822',
            'Drama Inggris, Sandiwara Inggris',
            NULL,
            '822 Drama Inggris, Sandiwara Inggris',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '820' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kesusastraan Inggris"},{"type":"group_header","text":"Kesusastraan Jerman dan Kesusastraan yang Berkaitan dengan Bahasa Jerman"}]'::jsonb,
            '[{"file":"Kelas 820-829.pdf","page":2,"raw_title":"822 Drama Inggris, Sandiwara Inggris"},{"file":"Kelas 830-839.pdf","page":2,"raw_title":"822 Drama Jerman, Sandiwara Jerman"}]'::jsonb,
            2,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '823'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '823',
            'Fiksi Inggris, Prosa Inggris',
            NULL,
            '823 Fiksi Inggris, Prosa Inggris',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '820' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kesusastraan Inggris"},{"type":"note","text":"Novel Inggris masuk ke kelas ini."},{"type":"group_header","text":"Kesusastraan Jerman dan Kesusastraan yang Berkaitan dengan Bahasa Jerman"},{"type":"note","text":"Novel Jerman masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 820-829.pdf","page":2,"raw_title":"823 Fiksi Inggris, Prosa Inggris"},{"file":"Kelas 830-839.pdf","page":2,"raw_title":"823 Fiksi Jerman, Prosa Jerman"}]'::jsonb,
            2,
            'Novel Inggris masuk ke kelas ini.
Novel Jerman masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '824'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '824',
            'Esai Inggris',
            NULL,
            '824 Esai Inggris',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '820' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kesusastraan Inggris"},{"type":"group_header","text":"Kesusastraan Jerman dan Kesusastraan yang Berkaitan dengan Bahasa Jerman"}]'::jsonb,
            '[{"file":"Kelas 820-829.pdf","page":2,"raw_title":"824 Esai Inggris"},{"file":"Kelas 830-839.pdf","page":2,"raw_title":"824 Esai Jerman"}]'::jsonb,
            2,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '825'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '825',
            'Pidato Inggris, Wacana Inggris',
            NULL,
            '825 Pidato Inggris, Wacana Inggris',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '820' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kesusastraan Inggris"},{"type":"group_header","text":"Kesusastraan Jerman dan Kesusastraan yang Berkaitan dengan Bahasa Jerman"}]'::jsonb,
            '[{"file":"Kelas 820-829.pdf","page":2,"raw_title":"825 Pidato Inggris, Wacana Inggris"},{"file":"Kelas 830-839.pdf","page":2,"raw_title":"825 Pidato Jerman, Wacana Jerman"}]'::jsonb,
            2,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '826'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '826',
            'Surat-surat Inggris',
            NULL,
            '826 Surat-surat Inggris',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '820' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kesusastraan Inggris"},{"type":"group_header","text":"Kesusastraan Jerman dan Kesusastraan yang Berkaitan dengan Bahasa Jerman"}]'::jsonb,
            '[{"file":"Kelas 820-829.pdf","page":2,"raw_title":"826 Surat-surat Inggris"},{"file":"Kelas 830-839.pdf","page":2,"raw_title":"826 Surat-surat Jerman"}]'::jsonb,
            2,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '827'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '827',
            'Humor dan Satire Inggris',
            NULL,
            '827 Humor dan Satire Inggris',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '820' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kesusastraan Inggris"},{"type":"group_header","text":"Kesusastraan Jerman dan Kesusastraan yang Berkaitan dengan Bahasa Jerman"}]'::jsonb,
            '[{"file":"Kelas 820-829.pdf","page":3,"raw_title":"827 Humor dan Satire Inggris"},{"file":"Kelas 830-839.pdf","page":2,"raw_title":"827 Humor dan Satire Jerman"}]'::jsonb,
            3,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '828'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '828',
            'Aneka Ragam Karya Tulis Inggris',
            NULL,
            '828 Aneka Ragam Karya Tulis Inggris',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '820' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kesusastraan Inggris"},{"type":"note","text":"Kesusastraan dari Negara-negara Berbahasa Inggris Lainnya"},{"type":"group_header","text":"Kesusastraan Jerman dan Kesusastraan yang Berkaitan dengan Bahasa Jerman"},{"type":"note","text":"Kesusastraan Bahasa-bahasa Jermanik Lainnya"}]'::jsonb,
            '[{"file":"Kelas 820-829.pdf","page":3,"raw_title":"828 Aneka Ragam Karya Tulis Inggris"},{"file":"Kelas 830-839.pdf","page":2,"raw_title":"828 Aneka Ragam Karya Tulis Jerman"}]'::jsonb,
            3,
            'Kesusastraan dari Negara-negara Berbahasa Inggris Lainnya
Kesusastraan Bahasa-bahasa Jermanik Lainnya'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '829'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '829',
            'Kesusastraan Inggris Kuno, Kesusastraan Anglo-Saxon',
            NULL,
            '829 Kesusastraan Inggris Kuno, Kesusastraan Anglo-Saxon',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '820' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kesusastraan Inggris"},{"type":"note","text":"Karya komprehensif tentang sastra Inggris Kuno masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 820-829.pdf","page":5,"raw_title":"829 Kesusastraan Inggris Kuno, Kesusastraan Anglo-Saxon"}]'::jsonb,
            5,
            'Karya komprehensif tentang sastra Inggris Kuno masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '820.72'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '820.72',
            'Riset Penelitian Sastra Inggris',
            NULL,
            '820.72 Riset Penelitian Sastra Inggris',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '820.7' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kesusastraan Inggris"}]'::jsonb,
            '[{"file":"Kelas 820-829.pdf","page":2,"raw_title":"820.72 Riset Penelitian Sastra Inggris"}]'::jsonb,
            2,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '822.3'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '822.3',
            'Drama Inggris pada Periode Elizabeth Tahun 1558 - 1625',
            NULL,
            '822.3 Drama Inggris pada Periode Elizabeth Tahun 1558 - 1625',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '822' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kesusastraan Inggris"}]'::jsonb,
            '[{"file":"Kelas 820-829.pdf","page":2,"raw_title":"822.3 Drama Inggris pada Periode Elizabeth Tahun 1558 - 1625"}]'::jsonb,
            2,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '828.99'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '828.99',
            'Kesusastraan dari Negara-negara Berbahasa Inggris Lainnya',
            NULL,
            '828.99 Kesusastraan dari Negara-negara Berbahasa Inggris Lainnya',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '828' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kesusastraan Inggris"},{"type":"note","text":"Nomor opsional: berdasarkan Jadwal DDC Edisi 23 Volume 3 halaman 799 kelaskan di sini untuk sastra dari negara-negara berbahasa"},{"type":"note","text":"Inggris seperti Afrika Selatan, Australia, India, Irlandia, Selandia Baru, Singapura, Skotlandia, Wales, dan lain-lain dengan diberi inisial"},{"type":"note","text":"sesuai asal negara masing-masing."},{"type":"example","text":"Contoh: sastra Afrika Selatan berbahasa Inggris SA820, sastra Australia berbahasa Inggris A820, sastra India berbahasa Inggris In820,"},{"type":"note","text":"sastra Irlandia berbahasa Inggris Ir820, sastra Selandia Baru berbahasa Inggris NZ820, sastra Skotlandia berbahasa Inggris S820,"},{"type":"note","text":"sastra Wales berbahasa Inggris W820, dan lain-lain."}]'::jsonb,
            '[{"file":"Kelas 820-829.pdf","page":3,"raw_title":"828.99 Kesusastraan dari Negara-negara Berbahasa Inggris Lainnya"}]'::jsonb,
            3,
            'Nomor opsional: berdasarkan Jadwal DDC Edisi 23 Volume 3 halaman 799 kelaskan di sini untuk sastra dari negara-negara berbahasa
Inggris seperti Afrika Selatan, Australia, India, Irlandia, Selandia Baru, Singapura, Skotlandia, Wales, dan lain-lain dengan diberi inisial
sesuai asal negara masing-masing.
Contoh: sastra Afrika Selatan berbahasa Inggris SA820, sastra Australia berbahasa Inggris A820, sastra India berbahasa Inggris In820,
sastra Irlandia berbahasa Inggris Ir820, sastra Selandia Baru berbahasa Inggris NZ820, sastra Skotlandia berbahasa Inggris S820,
sastra Wales berbahasa Inggris W820, dan lain-lain.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '828.994 - 828.999'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '828.994 - 828.999',
            'Kesusastraan Berbahasa Inggris dari Negara-negara Lain',
            NULL,
            '828.994 - 828.999 Kesusastraan Berbahasa Inggris dari Negara-negara Lain',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '828' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'number_range',
            'verified',
            'pending',
            TRUE,
            FALSE,
            '[{"type":"group_header","text":"Kesusastraan Inggris"},{"type":"note","text":"Tambahkan nomor dasar 828.99 notasi 4 - 9 dari Tabel 2 ."},{"type":"example","text":"Contoh: kesusastraan Singapura berbahasa Inggris 828.995957 ."}]'::jsonb,
            '[{"file":"Kelas 820-829.pdf","page":4,"raw_title":"828.994 - 828.999 Kesusastraan Berbahasa Inggris dari Negara-negara Lain"}]'::jsonb,
            4,
            'Tambahkan nomor dasar 828.99 notasi 4 - 9 dari Tabel 2 .
Contoh: kesusastraan Singapura berbahasa Inggris 828.995957 .'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '829.1'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '829.1',
            'Puisi Anglo-Saxon',
            NULL,
            '829.1 Puisi Anglo-Saxon',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '829' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kesusastraan Inggris"}]'::jsonb,
            '[{"file":"Kelas 820-829.pdf","page":5,"raw_title":"829.1 Puisi Anglo-Saxon"}]'::jsonb,
            5,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '829.2'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '829.2',
            'Caedmon',
            NULL,
            '829.2 Caedmon',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '829' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kesusastraan Inggris"}]'::jsonb,
            '[{"file":"Kelas 820-829.pdf","page":5,"raw_title":"829.2 Caedmon"}]'::jsonb,
            5,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '829.3'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '829.3',
            'Beowulf',
            NULL,
            '829.3 Beowulf',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '829' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kesusastraan Inggris"}]'::jsonb,
            '[{"file":"Kelas 820-829.pdf","page":5,"raw_title":"829.3 Beowulf"}]'::jsonb,
            5,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '829.4'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '829.4',
            'Cynewulf',
            NULL,
            '829.4 Cynewulf',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '829' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kesusastraan Inggris"}]'::jsonb,
            '[{"file":"Kelas 820-829.pdf","page":5,"raw_title":"829.4 Cynewulf"}]'::jsonb,
            5,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '829.8'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '829.8',
            'Prosa Anglo-Saxon',
            NULL,
            '829.8 Prosa Anglo-Saxon',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '829' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kesusastraan Inggris"},{"type":"note","text":"*Keterangan: berdasarkan Jadwal DDC Edisi 23 Volume 3 halaman 773 - 774, nomor dasar 820 juga dapat digunakan untuk sastra dari"},{"type":"note","text":"Amerika Serikat apabila nomor dasar 810 sudah digunakan untuk sastra negara tertentu."}]'::jsonb,
            '[{"file":"Kelas 820-829.pdf","page":5,"raw_title":"829.8 Prosa Anglo-Saxon"}]'::jsonb,
            5,
            '*Keterangan: berdasarkan Jadwal DDC Edisi 23 Volume 3 halaman 773 - 774, nomor dasar 820 juga dapat digunakan untuk sastra dari
Amerika Serikat apabila nomor dasar 810 sudah digunakan untuk sastra negara tertentu.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '822.33'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '822.33',
            'Drama William Shakespeare',
            NULL,
            '822.33 Drama William Shakespeare',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '822.3' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kesusastraan Inggris"},{"type":"example","text":"Contoh: Hamlet, Romeo and Juliet, Othello."}]'::jsonb,
            '[{"file":"Kelas 820-829.pdf","page":2,"raw_title":"822.33 Drama William Shakespeare"}]'::jsonb,
            2,
            'Contoh: Hamlet, Romeo and Juliet, Othello.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '828.9911'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '828.9911',
            'Kesusastraan Skotlandia Berbahasa Inggris',
            NULL,
            '828.9911 Kesusastraan Skotlandia Berbahasa Inggris',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '828.99' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kesusastraan Inggris"},{"type":"note","text":"Tambahkan pada nomor dasar 828.9911 notasi dari Tabel 3 ."},{"type":"example","text":"Contoh: puisi Skotlandia 828.99111 , drama Skotlandia 828.99112 , fiksi Skotlandia 828.99113 , esai Skotlandia 828.99114 , pidato"},{"type":"note","text":"Skotlandia 828.99115 , surat-surat Skotlandia 828.99116 , humor dan satire Skotlandia 828.99117 , aneka ragam karya tulis Skotlandia"}]'::jsonb,
            '[{"file":"Kelas 820-829.pdf","page":3,"raw_title":"828.9911 Kesusastraan Skotlandia Berbahasa Inggris"}]'::jsonb,
            3,
            'Tambahkan pada nomor dasar 828.9911 notasi dari Tabel 3 .
Contoh: puisi Skotlandia 828.99111 , drama Skotlandia 828.99112 , fiksi Skotlandia 828.99113 , esai Skotlandia 828.99114 , pidato
Skotlandia 828.99115 , surat-surat Skotlandia 828.99116 , humor dan satire Skotlandia 828.99117 , aneka ragam karya tulis Skotlandia'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '828.9915'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '828.9915',
            'Kesusastraan Irlandia Berbahasa Inggris',
            NULL,
            '828.9915 Kesusastraan Irlandia Berbahasa Inggris',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '828.99' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kesusastraan Inggris"},{"type":"note","text":"Tambahkan pada nomor dasar 828.9915 notasi dari Tabel 3 ."},{"type":"example","text":"Contoh: puisi Irlandia 828.99151 , drama Irlandia 828.99152 , fiksi Irlandia 828.99153 , esai Irlandia 828.99154 , pidato Irlandia 828.99155 ,"},{"type":"note","text":"surat-surat Irlandia 828.99156 , humor dan satire Irlandia 828.99157 , aneka ragam karya tulis Irlandia 828.99158 ."}]'::jsonb,
            '[{"file":"Kelas 820-829.pdf","page":3,"raw_title":"828.9915 Kesusastraan Irlandia Berbahasa Inggris"}]'::jsonb,
            3,
            'Tambahkan pada nomor dasar 828.9915 notasi dari Tabel 3 .
Contoh: puisi Irlandia 828.99151 , drama Irlandia 828.99152 , fiksi Irlandia 828.99153 , esai Irlandia 828.99154 , pidato Irlandia 828.99155 ,
surat-surat Irlandia 828.99156 , humor dan satire Irlandia 828.99157 , aneka ragam karya tulis Irlandia 828.99158 .'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '828.9929'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '828.9929',
            'Kesusastraan Wales Berbahasa Inggris',
            NULL,
            '828.9929 Kesusastraan Wales Berbahasa Inggris',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '828.99' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kesusastraan Inggris"},{"type":"note","text":"Tambahkan pada nomor dasar 828.9929 notasi dari Tabel 3 ."},{"type":"example","text":"Contoh: puisi Wales 828.99291 , drama Wales 828.99292 , fiksi Wales 828.99293 , esai Wales 828.99294 , pidato Wales 828.99295 ,"},{"type":"note","text":"surat-surat Wales 828.99296 , humor dan satire Wales 828.99297 , aneka ragam karya tulis Wales 828.99298 ."}]'::jsonb,
            '[{"file":"Kelas 820-829.pdf","page":3,"raw_title":"828.9929 Kesusastraan Wales Berbahasa Inggris"}]'::jsonb,
            3,
            'Tambahkan pada nomor dasar 828.9929 notasi dari Tabel 3 .
Contoh: puisi Wales 828.99291 , drama Wales 828.99292 , fiksi Wales 828.99293 , esai Wales 828.99294 , pidato Wales 828.99295 ,
surat-surat Wales 828.99296 , humor dan satire Wales 828.99297 , aneka ragam karya tulis Wales 828.99298 .'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '828.9933'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '828.9933',
            'Kesusastraan Selandia Baru Berbahasa Inggris',
            NULL,
            '828.9933 Kesusastraan Selandia Baru Berbahasa Inggris',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '828.99' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kesusastraan Inggris"},{"type":"note","text":"Tambahkan pada nomor dasar 828.9933 notasi dari Tabel 3 ."},{"type":"example","text":"Contoh: puisi Selandia Baru 828.99331 , drama Selandia Baru 828.99332 , fiksi Selandia Baru 828.99333 , esai Selandia Baru"}]'::jsonb,
            '[{"file":"Kelas 820-829.pdf","page":4,"raw_title":"828.9933 Kesusastraan Selandia Baru Berbahasa Inggris"}]'::jsonb,
            4,
            'Tambahkan pada nomor dasar 828.9933 notasi dari Tabel 3 .
Contoh: puisi Selandia Baru 828.99331 , drama Selandia Baru 828.99332 , fiksi Selandia Baru 828.99333 , esai Selandia Baru'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '828.9934'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '828.9934',
            'Kesusastraan Australia Berbahasa Inggris',
            NULL,
            '828.9934 Kesusastraan Australia Berbahasa Inggris',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '828.99' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kesusastraan Inggris"},{"type":"note","text":"Tambahkan pada nomor dasar 828.9934 notasi dari Tabel 3 ."},{"type":"example","text":"Contoh: puisi Australia 828.99341 , drama Australia 828.99342 , fiksi Australia 828.99343 , esai Australia 828.99344 , pidato Australia"}]'::jsonb,
            '[{"file":"Kelas 820-829.pdf","page":4,"raw_title":"828.9934 Kesusastraan Australia Berbahasa Inggris"}]'::jsonb,
            4,
            'Tambahkan pada nomor dasar 828.9934 notasi dari Tabel 3 .
Contoh: puisi Australia 828.99341 , drama Australia 828.99342 , fiksi Australia 828.99343 , esai Australia 828.99344 , pidato Australia'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '828.9935'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '828.9935',
            'Kesusastraan India Berbahasa Inggris',
            NULL,
            '828.9935 Kesusastraan India Berbahasa Inggris',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '828.99' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kesusastraan Inggris"},{"type":"note","text":"Tambahkan pada nomor dasar 828.9935 notasi dari Tabel 3 ."},{"type":"example","text":"Contoh: puisi India 828.99351 , drama India 828.99352 , fiksi India 828.99353 , esai India 828.99354 , pidato India 828.99355 , surat-surat"},{"type":"note","text":"India 828.99356 ,humor dan satire India 828.99357 , aneka ragam karya tulis India 828.99358 ."}]'::jsonb,
            '[{"file":"Kelas 820-829.pdf","page":4,"raw_title":"828.9935 Kesusastraan India Berbahasa Inggris"}]'::jsonb,
            4,
            'Tambahkan pada nomor dasar 828.9935 notasi dari Tabel 3 .
Contoh: puisi India 828.99351 , drama India 828.99352 , fiksi India 828.99353 , esai India 828.99354 , pidato India 828.99355 , surat-surat
India 828.99356 ,humor dan satire India 828.99357 , aneka ragam karya tulis India 828.99358 .'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '828.9936'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '828.9936',
            'Kesusastraan Afrika Selatan Berbahasa Inggris',
            NULL,
            '828.9936 Kesusastraan Afrika Selatan Berbahasa Inggris',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '828.99' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kesusastraan Inggris"},{"type":"note","text":"Tambahkan pada nomor dasar 828.9936 notasi dari Tabel 3 ."},{"type":"example","text":"Contoh: puisi Afrika Selatan 828.99361 , drama Afrika Selatan 828.99362 , fiksi Afrika Selatan 828.99363 , esai Afrika Selatan 828.99364 ,"},{"type":"note","text":"pidato Afrika Selatan 828.99365 , surat-surat Afrika Selatan 828.99366 , humor dan satire Afrika Selatan 828.99367 , aneka ragam karya"},{"type":"note","text":"tulis Afrika Selatan 828.99368 ."}]'::jsonb,
            '[{"file":"Kelas 820-829.pdf","page":4,"raw_title":"828.9936 Kesusastraan Afrika Selatan Berbahasa Inggris"}]'::jsonb,
            4,
            'Tambahkan pada nomor dasar 828.9936 notasi dari Tabel 3 .
Contoh: puisi Afrika Selatan 828.99361 , drama Afrika Selatan 828.99362 , fiksi Afrika Selatan 828.99363 , esai Afrika Selatan 828.99364 ,
pidato Afrika Selatan 828.99365 , surat-surat Afrika Selatan 828.99366 , humor dan satire Afrika Selatan 828.99367 , aneka ragam karya
tulis Afrika Selatan 828.99368 .'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '828.99118'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '828.99118',
            '.',
            NULL,
            '828.99118 .',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '828.9911' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kesusastraan Inggris"}]'::jsonb,
            '[{"file":"Kelas 820-829.pdf","page":3,"raw_title":"828.99118 ."}]'::jsonb,
            3,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '828.99334'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '828.99334',
            ', pidato Selandia Baru 828.99335 , surat-surat Selandia Baru 828.99336 , humor dan satire Selandia Baru 828.99337 , aneka',
            NULL,
            '828.99334 , pidato Selandia Baru 828.99335 , surat-surat Selandia Baru 828.99336 , humor dan satire Selandia Baru 828.99337 , aneka',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '828.9933' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kesusastraan Inggris"},{"type":"note","text":"ragam karya tulis Selandia Baru 828.99338 ."}]'::jsonb,
            '[{"file":"Kelas 820-829.pdf","page":4,"raw_title":"828.99334 , pidato Selandia Baru 828.99335 , surat-surat Selandia Baru 828.99336 , humor dan satire Selandia Baru 828.99337 , aneka"}]'::jsonb,
            4,
            'ragam karya tulis Selandia Baru 828.99338 .'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '828.99345'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '828.99345',
            ', surat-surat Australia 828.99346 , humor dan satire Australia 828.99347 , aneka ragam karya tulis Australia 828.99348 .',
            NULL,
            '828.99345 , surat-surat Australia 828.99346 , humor dan satire Australia 828.99347 , aneka ragam karya tulis Australia 828.99348 .',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '828.9934' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kesusastraan Inggris"}]'::jsonb,
            '[{"file":"Kelas 820-829.pdf","page":4,"raw_title":"828.99345 , surat-surat Australia 828.99346 , humor dan satire Australia 828.99347 , aneka ragam karya tulis Australia 828.99348 ."}]'::jsonb,
            4,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    RAISE NOTICE 'DDC 820–829 (Kesusastraan Inggris & Inggris Kuno / Anglo-Saxon) Selesai: % baru dimasukkan, % dilewati.', v_inserted_count, v_skipped_count;
END $$;
