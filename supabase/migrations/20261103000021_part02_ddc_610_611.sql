-- ====================================================================
-- Maktabah Elektronik — DDC 610–611 (Kedokteran & Anatomi Manusia) (Bagian 02 dari 24)
-- Total Entri: 102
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
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '610'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '610',
            'Ilmu Kedokteran dan Kesehatan',
            NULL,
            '610 Ilmu Kedokteran dan Kesehatan',
            2,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '600' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"},{"type":"note","text":"Teknologi layanan kedokteran masuk ke kelas ini."},{"type":"note","text":"Ilmu kedokteran umum, ilmu pengobatan, pengobatan dan kesehatan masuk ke kelas ini."},{"type":"note","text":"Begitu juga ilmu kedokteran tradisional, ilmu pengobatan tradisional."},{"type":"exclusion_note","text":"Jangan digunakan untuk ilmu kesehatan umum; kelaskan di 613."},{"type":"exclusion_note","text":"Jangan digunakan untuk ilmu keperawatan umum; kelaskan di 610.73."},{"type":"exclusion_note","text":"Jangan digunakan untuk ilmu kandungan dan ilmu kebidanan umum; kelaskan di 618.2."},{"type":"exclusion_note","text":"Jangan digunakan untuk ilmu keperawatan anak; kelaskan di 618.92."},{"type":"exclusion_note","text":"Jangan digunakan untuk ilmu keperawatan pada orang lanjut usia; kelaskan di 618.97."},{"type":"note","text":"Subdivisi Standar dari Ilmu Kedokteran dan Ilmu Kesehatan"}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":1,"raw_title":"610 Ilmu Kedokteran dan Kesehatan"}]'::jsonb,
            1,
            'Teknologi layanan kedokteran masuk ke kelas ini.
Ilmu kedokteran umum, ilmu pengobatan, pengobatan dan kesehatan masuk ke kelas ini.
Begitu juga ilmu kedokteran tradisional, ilmu pengobatan tradisional.
Jangan digunakan untuk ilmu kesehatan umum; kelaskan di 613.
Jangan digunakan untuk ilmu keperawatan umum; kelaskan di 610.73.
Jangan digunakan untuk ilmu kandungan dan ilmu kebidanan umum; kelaskan di 618.2.
Jangan digunakan untuk ilmu keperawatan anak; kelaskan di 618.92.
Jangan digunakan untuk ilmu keperawatan pada orang lanjut usia; kelaskan di 618.97.
Subdivisi Standar dari Ilmu Kedokteran dan Ilmu Kesehatan'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '610.1'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '610.1',
            'Filsafat dan Teori Ilmu Kedokteran, Filsafat dan Teori Ilmu Kesehatan',
            NULL,
            '610.1 Filsafat dan Teori Ilmu Kedokteran, Filsafat dan Teori Ilmu Kesehatan',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '610' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"},{"type":"note","text":"Filsafat dan teori ilmu keperawatan, filsafat dan teori ilmu kebidanan masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":1,"raw_title":"610.1 Filsafat dan Teori Ilmu Kedokteran, Filsafat dan Teori Ilmu Kesehatan"}]'::jsonb,
            1,
            'Filsafat dan teori ilmu keperawatan, filsafat dan teori ilmu kebidanan masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '610.3'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '610.3',
            'Kamus Kedokteran, Kamus Kesehatan, Ensiklopedia Kedokteran, Ensiklopedia Kesehatan, Konkordans Kedokteran, Konkordans',
            NULL,
            '610.3 Kamus Kedokteran, Kamus Kesehatan, Ensiklopedia Kedokteran, Ensiklopedia Kesehatan, Konkordans Kedokteran, Konkordans',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '610' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"},{"type":"note","text":"Kesehatan"},{"type":"note","text":"Kamus keperawatan, ensiklopedia keperawatan, konkordans keperawatan masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":2,"raw_title":"610.3 Kamus Kedokteran, Kamus Kesehatan, Ensiklopedia Kedokteran, Ensiklopedia Kesehatan, Konkordans Kedokteran, Konkordans"}]'::jsonb,
            2,
            'Kesehatan
Kamus keperawatan, ensiklopedia keperawatan, konkordans keperawatan masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '610.5'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '610.5',
            'Terbitan Berseri Kedokteran, Terbitan Berkala Kedokteran, Terbitan Berseri Kesehatan, Terbitan Berkala Kesehatan',
            NULL,
            '610.5 Terbitan Berseri Kedokteran, Terbitan Berkala Kedokteran, Terbitan Berseri Kesehatan, Terbitan Berkala Kesehatan',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '610' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"},{"type":"note","text":"Majalah kedokteran, jurnal kedokteran, buletin kedokteran, majalah kesehatan, jurnal kesehatan, buletin kesehatan masuk ke kelas ini."},{"type":"note","text":"Begitu juga majalah keperawatan, jurnal keperawatan, buletin keperawatan."}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":2,"raw_title":"610.5 Terbitan Berseri Kedokteran, Terbitan Berkala Kedokteran, Terbitan Berseri Kesehatan, Terbitan Berkala Kesehatan"}]'::jsonb,
            2,
            'Majalah kedokteran, jurnal kedokteran, buletin kedokteran, majalah kesehatan, jurnal kesehatan, buletin kesehatan masuk ke kelas ini.
Begitu juga majalah keperawatan, jurnal keperawatan, buletin keperawatan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '610.6'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '610.6',
            'Organisasi dan Manajemen Kedokteran',
            NULL,
            '610.6 Organisasi dan Manajemen Kedokteran',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '610' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"},{"type":"note","text":"Organisasi dan manajemen kesehatan masuk ke kelas ini."},{"type":"note","text":"Berdasarkan instruksi Tabel 1 Edisi 23 halaman 188: tambahkan pada nomor dasar 610.60 notasi 3 - 9 dari Tabel 2 ."},{"type":"example","text":"Contoh: Ikatan Dokter Indonesia/IDI 610.60598."},{"type":"note","text":"Tambahkan pada nomor dasar 610.60 notasi dari Tabel 2 Perluasan Wilayah Indonesia untuk lokasi yang lebih rinci."},{"type":"example","text":"Contoh: Ikatan Dokter Indonesia cabang Kota Depok 610.605982413."}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":2,"raw_title":"610.6 Organisasi dan Manajemen Kedokteran"}]'::jsonb,
            2,
            'Organisasi dan manajemen kesehatan masuk ke kelas ini.
Berdasarkan instruksi Tabel 1 Edisi 23 halaman 188: tambahkan pada nomor dasar 610.60 notasi 3 - 9 dari Tabel 2 .
Contoh: Ikatan Dokter Indonesia/IDI 610.60598.
Tambahkan pada nomor dasar 610.60 notasi dari Tabel 2 Perluasan Wilayah Indonesia untuk lokasi yang lebih rinci.
Contoh: Ikatan Dokter Indonesia cabang Kota Depok 610.605982413.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '610.7'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '610.7',
            'Pendidikan Kedokteran, Pendidikan Kesehatan, Pelatihan Kedokteran, Pelatihan Kesehatan',
            NULL,
            '610.7 Pendidikan Kedokteran, Pendidikan Kesehatan, Pelatihan Kedokteran, Pelatihan Kesehatan',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '610' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"},{"type":"exclusion_note","text":"Jangan digunakan untuk pendidikan kebidanan dan kandungan; kelaskan di 618.2007."}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":3,"raw_title":"610.7 Pendidikan Kedokteran, Pendidikan Kesehatan, Pelatihan Kedokteran, Pelatihan Kesehatan"}]'::jsonb,
            3,
            'Jangan digunakan untuk pendidikan kebidanan dan kandungan; kelaskan di 618.2007.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '610.9'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '610.9',
            'Sejarah Ilmu Kedokteran dan Kesehatan, Lokasi Geografis Tertentu Ilmu Kedokteran dan Kesehatan',
            NULL,
            '610.9 Sejarah Ilmu Kedokteran dan Kesehatan, Lokasi Geografis Tertentu Ilmu Kedokteran dan Kesehatan',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '610' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"},{"type":"note","text":"Sejarah ilmu keperawatan masuk ke kelas ini."},{"type":"note","text":"Tambahkan notasi dari Tabel 2 atau Tabel 2 Perluasan Wilayah Indonesia apabila diperlukan."},{"type":"example","text":"Contoh: ilmu kedokteran dan kesehatan di Indonesia 610.9598, sejarah ilmu keperawatan di Indonesia 610.9598, ilmu pengobatan"},{"type":"note","text":"tradisional Indonesia 610.9598, ilmu kedokteran tradisional Cina 610.951."},{"type":"exclusion_note","text":"Jangan digunakan untuk sejarah ilmu kebidanan dan kandungan; kelaskan di 618.2009."}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":4,"raw_title":"610.9 Sejarah Ilmu Kedokteran dan Kesehatan, Lokasi Geografis Tertentu Ilmu Kedokteran dan Kesehatan"}]'::jsonb,
            4,
            'Sejarah ilmu keperawatan masuk ke kelas ini.
Tambahkan notasi dari Tabel 2 atau Tabel 2 Perluasan Wilayah Indonesia apabila diperlukan.
Contoh: ilmu kedokteran dan kesehatan di Indonesia 610.9598, sejarah ilmu keperawatan di Indonesia 610.9598, ilmu pengobatan
tradisional Indonesia 610.9598, ilmu kedokteran tradisional Cina 610.951.
Jangan digunakan untuk sejarah ilmu kebidanan dan kandungan; kelaskan di 618.2009.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '610.21'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '610.21',
            'Statistik Kedokteran, Statistik Kesehatan',
            NULL,
            '610.21 Statistik Kedokteran, Statistik Kesehatan',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '610' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"},{"type":"note","text":"Statistik keperawatan masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":1,"raw_title":"610.21 Statistik Kedokteran, Statistik Kesehatan"}]'::jsonb,
            1,
            'Statistik keperawatan masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '610.25'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '610.25',
            'Direktori Kedokteran, Direktori Kesehatan',
            NULL,
            '610.25 Direktori Kedokteran, Direktori Kesehatan',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '610' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"},{"type":"note","text":"Direktori keperawatan masuk ke kelas ini."},{"type":"note","text":"Begitu juga dokumentasi medis, dokumentasi kedokteran, dokumentasi keperawatan."}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":1,"raw_title":"610.25 Direktori Kedokteran, Direktori Kesehatan"}]'::jsonb,
            1,
            'Direktori keperawatan masuk ke kelas ini.
Begitu juga dokumentasi medis, dokumentasi kedokteran, dokumentasi keperawatan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '610.28'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '610.28',
            'Teknik, Prosedur, Alat-alat, Perlengkapan, Bahan-bahan, Instrumentasi Medis',
            NULL,
            '610.28 Teknik, Prosedur, Alat-alat, Perlengkapan, Bahan-bahan, Instrumentasi Medis',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '610' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"},{"type":"note","text":"Karya komprehensif tentang teknik biomedis/teknik biomedik masuk ke kelas ini."},{"type":"note","text":"Begitu juga stetoskop, tensi meter, jarum suntik, infus, dan lain-lain."},{"type":"note","text":"Begitu juga karya tentang analis medis, analisa medis, pengolahan dan analisa data kedokteran, pengolahan dan analisa data"},{"type":"note","text":"kesehatan, pengolahan dan analisa data keperawatan."}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":2,"raw_title":"610.28 Teknik, Prosedur, Alat-alat, Perlengkapan, Bahan-bahan, Instrumentasi Medis"}]'::jsonb,
            2,
            'Karya komprehensif tentang teknik biomedis/teknik biomedik masuk ke kelas ini.
Begitu juga stetoskop, tensi meter, jarum suntik, infus, dan lain-lain.
Begitu juga karya tentang analis medis, analisa medis, pengolahan dan analisa data kedokteran, pengolahan dan analisa data
kesehatan, pengolahan dan analisa data keperawatan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '611'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '611',
            'Anatomi Manusia',
            NULL,
            '611 Anatomi Manusia',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '610' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"},{"type":"note","text":"Karya komprehensif tentang struktur tubuh manusia masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":5,"raw_title":"611 Anatomi Manusia"}]'::jsonb,
            5,
            'Karya komprehensif tentang struktur tubuh manusia masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '610.72'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '610.72',
            'Riset Penelitian Kedokteran, Riset Penelitian Kesehatan',
            NULL,
            '610.72 Riset Penelitian Kedokteran, Riset Penelitian Kesehatan',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '610.7' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"},{"type":"note","text":"Karya komprehensif tentang riset eksperimen biomedikal masuk ke kelas ini."},{"type":"note","text":"Begitu juga riset penelitian keperawatan."},{"type":"exclusion_note","text":"Jangan digunakan untuk penelitian pengobatan penyakit; kelaskan di 616.027."},{"type":"exclusion_note","text":"Jangan digunakan untuk riset penelitian kebidanan dan kandungan; kelaskan di 618.20072."}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":3,"raw_title":"610.72 Riset Penelitian Kedokteran, Riset Penelitian Kesehatan"}]'::jsonb,
            3,
            'Karya komprehensif tentang riset eksperimen biomedikal masuk ke kelas ini.
Begitu juga riset penelitian keperawatan.
Jangan digunakan untuk penelitian pengobatan penyakit; kelaskan di 616.027.
Jangan digunakan untuk riset penelitian kebidanan dan kandungan; kelaskan di 618.20072.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '610.73'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '610.73',
            'Keperawatan dan Layanan Kesehatan yang Berkaitan, Proses Keperawatan',
            NULL,
            '610.73 Keperawatan dan Layanan Kesehatan yang Berkaitan, Proses Keperawatan',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '610.7' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"},{"type":"note","text":"Karya komprehensif tentang ilmu keperawatan masuk ke kelas ini."},{"type":"note","text":"Begitu juga keperawatan untuk pasien pada umumnya."},{"type":"exclusion_note","text":"Jangan digunakan untuk perawatan pasien gawat darurat; kelaskan di 616.025."},{"type":"exclusion_note","text":"Jangan digunakan untuk perawatan pasien tahap akhir; kelaskan di 616.029."}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":3,"raw_title":"610.73 Keperawatan dan Layanan Kesehatan yang Berkaitan, Proses Keperawatan"}]'::jsonb,
            3,
            'Karya komprehensif tentang ilmu keperawatan masuk ke kelas ini.
Begitu juga keperawatan untuk pasien pada umumnya.
Jangan digunakan untuk perawatan pasien gawat darurat; kelaskan di 616.025.
Jangan digunakan untuk perawatan pasien tahap akhir; kelaskan di 616.029.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '610.92'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '610.92',
            'Ahli Medis, Ahli Kedokteran dan Kesehatan',
            NULL,
            '610.92 Ahli Medis, Ahli Kedokteran dan Kesehatan',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '610.9' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"},{"type":"note","text":"Nomor opsional: 926.1 biografi ahli medis, biografi ahli kedokteran dan kesehatan."},{"type":"note","text":"Dokter, petugas medis, perawat, suster, tenaga medis, tenaga kesehatan masuk ke kelas ini."},{"type":"note","text":"Begitu juga tabib, sinshe, dan tenaga medis tradisional lainnya."},{"type":"note","text":"Anatomi Manusia, Sitologi, Histologi"}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":4,"raw_title":"610.92 Ahli Medis, Ahli Kedokteran dan Kesehatan"}]'::jsonb,
            4,
            'Nomor opsional: 926.1 biografi ahli medis, biografi ahli kedokteran dan kesehatan.
Dokter, petugas medis, perawat, suster, tenaga medis, tenaga kesehatan masuk ke kelas ini.
Begitu juga tabib, sinshe, dan tenaga medis tradisional lainnya.
Anatomi Manusia, Sitologi, Histologi'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '610.153'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '610.153',
            'Fisika Kedokteran, Fisika Kesehatan, Fisika Medis',
            NULL,
            '610.153 Fisika Kedokteran, Fisika Kesehatan, Fisika Medis',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '610.1' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"},{"type":"note","text":"Fisika keperawatan masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":1,"raw_title":"610.153 Fisika Kedokteran, Fisika Kesehatan, Fisika Medis"}]'::jsonb,
            1,
            'Fisika keperawatan masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '610.696'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '610.696',
            'Hubungan di Bidang Medis, Komunikasi Medis',
            NULL,
            '610.696 Hubungan di Bidang Medis, Komunikasi Medis',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '610.6' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"},{"type":"note","text":"Hubungan antara personalia medis dengan pasien, hubungan antara dokter dengan pasien masuk ke kelas ini."},{"type":"note","text":"Begitu juga hubungan antara personalia medis dengan publik, hubungan antara dokter dengan publik."}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":2,"raw_title":"610.696 Hubungan di Bidang Medis, Komunikasi Medis"}]'::jsonb,
            2,
            'Hubungan antara personalia medis dengan pasien, hubungan antara dokter dengan pasien masuk ke kelas ini.
Begitu juga hubungan antara personalia medis dengan publik, hubungan antara dokter dengan publik.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '611.01'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '611.01',
            'Anatomi Embriologi, Embriologi Anatomi',
            NULL,
            '611.01 Anatomi Embriologi, Embriologi Anatomi',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '611' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":5,"raw_title":"611.01 Anatomi Embriologi, Embriologi Anatomi"}]'::jsonb,
            5,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '611.1'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '611.1',
            'Organ Kardiovaskular',
            NULL,
            '611.1 Organ Kardiovaskular',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '611' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"},{"type":"note","text":"Anatomi kardiovaskular masuk ke kelas ini."},{"type":"exclusion_note","text":"Jangan digunakan untuk sistem kardiovaskular; kelaskan di 612.1."},{"type":"exclusion_note","text":"Jangan digunakan untuk penyakit pada sistem kardiovaskular; kelaskan di 616.1."},{"type":"exclusion_note","text":"Jangan digunakan untuk bedah pada sistem kardiovaskular; kelaskan di 617.41."}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":6,"raw_title":"611.1 Organ Kardiovaskular"}]'::jsonb,
            6,
            'Anatomi kardiovaskular masuk ke kelas ini.
Jangan digunakan untuk sistem kardiovaskular; kelaskan di 612.1.
Jangan digunakan untuk penyakit pada sistem kardiovaskular; kelaskan di 616.1.
Jangan digunakan untuk bedah pada sistem kardiovaskular; kelaskan di 617.41.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '611.2'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '611.2',
            'Organ Pernapasan',
            NULL,
            '611.2 Organ Pernapasan',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '611' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"},{"type":"note","text":"Anatomi respirator masuk ke kelas ini."},{"type":"exclusion_note","text":"Jangan digunakan untuk sistem pernapasan; kelaskan di 612.2."},{"type":"exclusion_note","text":"Jangan digunakan untuk penyakit pada sistem pernapasan; kelaskan di 616.2."},{"type":"exclusion_note","text":"Jangan digunakan untuk penyakit THT; kelaskan di 617.51."},{"type":"exclusion_note","text":"Jangan digunakan untuk bedah pada sistem pernapasan; kelaskan di 617.54."}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":7,"raw_title":"611.2 Organ Pernapasan"}]'::jsonb,
            7,
            'Anatomi respirator masuk ke kelas ini.
Jangan digunakan untuk sistem pernapasan; kelaskan di 612.2.
Jangan digunakan untuk penyakit pada sistem pernapasan; kelaskan di 616.2.
Jangan digunakan untuk penyakit THT; kelaskan di 617.51.
Jangan digunakan untuk bedah pada sistem pernapasan; kelaskan di 617.54.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '611.3'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '611.3',
            'Organ Pencernaan',
            NULL,
            '611.3 Organ Pencernaan',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '611' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"},{"type":"note","text":"Anatomi digestif masuk ke kelas ini."},{"type":"exclusion_note","text":"Jangan digunakan untuk sistem pencernaan; kelaskan di 612.3."},{"type":"exclusion_note","text":"Jangan digunakan untuk penyakit pada sistem pencernaan; kelaskan di 616.3."},{"type":"exclusion_note","text":"Jangan digunakan untuk bedah pada sistem pencernaan; kelaskan di 617.43."}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":8,"raw_title":"611.3 Organ Pencernaan"}]'::jsonb,
            8,
            'Anatomi digestif masuk ke kelas ini.
Jangan digunakan untuk sistem pencernaan; kelaskan di 612.3.
Jangan digunakan untuk penyakit pada sistem pencernaan; kelaskan di 616.3.
Jangan digunakan untuk bedah pada sistem pencernaan; kelaskan di 617.43.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '611.4'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '611.4',
            'Sistem Kelenjar, Sistem Endokrin',
            NULL,
            '611.4 Sistem Kelenjar, Sistem Endokrin',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '611' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"},{"type":"note","text":"Anatomi endokrin, organ endokrin masuk ke kelas ini."},{"type":"exclusion_note","text":"Jangan digunakan untuk sistem endokrin; kelaskan di 612.4."},{"type":"exclusion_note","text":"Jangan digunakan untuk penyakit pada sistem endokrin; kelaskan di 616.4."},{"type":"exclusion_note","text":"Jangan digunakan untuk penyakit pada sistem kelenjar; kelaskan di 616.4."},{"type":"exclusion_note","text":"Jangan digunakan untuk bedah pada sistem endokrin; kelaskan di 617.44."}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":9,"raw_title":"611.4 Sistem Kelenjar, Sistem Endokrin"}]'::jsonb,
            9,
            'Anatomi endokrin, organ endokrin masuk ke kelas ini.
Jangan digunakan untuk sistem endokrin; kelaskan di 612.4.
Jangan digunakan untuk penyakit pada sistem endokrin; kelaskan di 616.4.
Jangan digunakan untuk penyakit pada sistem kelenjar; kelaskan di 616.4.
Jangan digunakan untuk bedah pada sistem endokrin; kelaskan di 617.44.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '611.6'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '611.6',
            'Organ Genitalia',
            NULL,
            '611.6 Organ Genitalia',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '611' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"},{"type":"exclusion_note","text":"Jangan digunakan untuk sistem genitalia; kelaskan di 612.6."},{"type":"exclusion_note","text":"Jangan digunakan untuk sistem urinari; kelaskan di 612.46."},{"type":"exclusion_note","text":"Jangan digunakan untuk penyakit pada sistem genitalia; kelaskan di 616.6."},{"type":"exclusion_note","text":"Jangan digunakan untuk bedah pada sistem genitalia; kelaskan di 617.46."},{"type":"exclusion_note","text":"Jangan digunakan untuk bedah pada saluran kencing; kelaskan di 617.461."}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":10,"raw_title":"611.6 Organ Genitalia"}]'::jsonb,
            10,
            'Jangan digunakan untuk sistem genitalia; kelaskan di 612.6.
Jangan digunakan untuk sistem urinari; kelaskan di 612.46.
Jangan digunakan untuk penyakit pada sistem genitalia; kelaskan di 616.6.
Jangan digunakan untuk bedah pada sistem genitalia; kelaskan di 617.46.
Jangan digunakan untuk bedah pada saluran kencing; kelaskan di 617.461.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '611.7'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '611.7',
            'Organ Muskuloskeletal dan Integumen',
            NULL,
            '611.7 Organ Muskuloskeletal dan Integumen',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '611' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"},{"type":"note","text":"Anatomi muskuloskeletal dan integumen atau anatomi muskuloskeletal saja masuk ke kelas ini."},{"type":"note","text":"Organ muskuloskeletal dan integumen atau organ muskuloskeletal saja masuk ke kelas ini."},{"type":"exclusion_note","text":"Jangan digunakan untuk integumen saja; kelaskan di 611.77."},{"type":"exclusion_note","text":"Jangan digunakan untuk sistem muskuloskeletal dan integumen; kelaskan di 612.7."},{"type":"exclusion_note","text":"Jangan digunakan untuk sistem integumen saja; kelaskan di 612.79."},{"type":"exclusion_note","text":"Jangan digunakan untuk penyakit pada integumen; kelaskan di 616.5."},{"type":"exclusion_note","text":"Jangan digunakan untuk penyakit pada sistem muskuloskeletal; kelaskan di 616.7."},{"type":"exclusion_note","text":"Jangan digunakan untuk bedah pada sistem muskuloskeletal; kelaskan di 617.47."}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":11,"raw_title":"611.7 Organ Muskuloskeletal dan Integumen"}]'::jsonb,
            11,
            'Anatomi muskuloskeletal dan integumen atau anatomi muskuloskeletal saja masuk ke kelas ini.
Organ muskuloskeletal dan integumen atau organ muskuloskeletal saja masuk ke kelas ini.
Jangan digunakan untuk integumen saja; kelaskan di 611.77.
Jangan digunakan untuk sistem muskuloskeletal dan integumen; kelaskan di 612.7.
Jangan digunakan untuk sistem integumen saja; kelaskan di 612.79.
Jangan digunakan untuk penyakit pada integumen; kelaskan di 616.5.
Jangan digunakan untuk penyakit pada sistem muskuloskeletal; kelaskan di 616.7.
Jangan digunakan untuk bedah pada sistem muskuloskeletal; kelaskan di 617.47.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '611.8'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '611.8',
            'Anatomi Sistem Saraf, Neuroanatomi, Organ Perasa',
            NULL,
            '611.8 Anatomi Sistem Saraf, Neuroanatomi, Organ Perasa',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '611' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"},{"type":"note","text":"Anatomi urat saraf, organ sensor manusia, struktur dan organisasi sistem saraf masuk ke kelas ini."},{"type":"note","text":"Begitu juga organ pancaindra."},{"type":"exclusion_note","text":"Jangan digunakan untuk fisiologi sistem saraf dan fisiologi sistem pancaindra; kelaskan di 612.8."},{"type":"exclusion_note","text":"Jangan digunakan untuk penyakit pada anatomi sistem saraf; kelaskan di 616.8."},{"type":"exclusion_note","text":"Jangan digunakan untuk bedah pada sistem saraf; kelaskan di 617.48."}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":13,"raw_title":"611.8 Anatomi Sistem Saraf, Neuroanatomi, Organ Perasa"}]'::jsonb,
            13,
            'Anatomi urat saraf, organ sensor manusia, struktur dan organisasi sistem saraf masuk ke kelas ini.
Begitu juga organ pancaindra.
Jangan digunakan untuk fisiologi sistem saraf dan fisiologi sistem pancaindra; kelaskan di 612.8.
Jangan digunakan untuk penyakit pada anatomi sistem saraf; kelaskan di 616.8.
Jangan digunakan untuk bedah pada sistem saraf; kelaskan di 617.48.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '611.9'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '611.9',
            'Anatomi Regional dan Topografis',
            NULL,
            '611.9 Anatomi Regional dan Topografis',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '611' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"},{"type":"note","text":"Anatomi punggung masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":14,"raw_title":"611.9 Anatomi Regional dan Topografis"}]'::jsonb,
            14,
            'Anatomi punggung masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '610.734'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '610.734',
            'Keperawatan Publik',
            NULL,
            '610.734 Keperawatan Publik',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '610.73' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":4,"raw_title":"610.734 Keperawatan Publik"}]'::jsonb,
            4,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '610.7306'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '610.7306',
            'Organisasi Keperawatan',
            NULL,
            '610.7306 Organisasi Keperawatan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '610.73' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"},{"type":"note","text":"Berdasarkan instruksi Tabel 1 Edisi 23 halaman 188: tambahkan pada nomor dasar 610.7360 notasi 3 - 9 dari Tabel 2 ."},{"type":"example","text":"Contoh: Persatuan Perawat Nasional Indonesia/PPNI 610.73060598."},{"type":"note","text":"Tambahkan nomor dasar 610.7360 notasi dari Tabel 2 Perluasan Wilayah Indonesia untuk lokasi yang lebih rinci."},{"type":"example","text":"Contoh: Persatuan Perawat Nasional Indonesia cabang Kota Banjarmasin 610.730605983611."}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":3,"raw_title":"610.7306 Organisasi Keperawatan"}]'::jsonb,
            3,
            'Berdasarkan instruksi Tabel 1 Edisi 23 halaman 188: tambahkan pada nomor dasar 610.7360 notasi 3 - 9 dari Tabel 2 .
Contoh: Persatuan Perawat Nasional Indonesia/PPNI 610.73060598.
Tambahkan nomor dasar 610.7360 notasi dari Tabel 2 Perluasan Wilayah Indonesia untuk lokasi yang lebih rinci.
Contoh: Persatuan Perawat Nasional Indonesia cabang Kota Banjarmasin 610.730605983611.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '610.7343'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '610.7343',
            'Keperawatan Komunitas, Keperawatan Masyarakat, Keperawatan Keluarga',
            NULL,
            '610.7343 Keperawatan Komunitas, Keperawatan Masyarakat, Keperawatan Keluarga',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '610.734' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"},{"type":"note","text":"Ilmu kesehatan masyarakat masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":4,"raw_title":"610.7343 Keperawatan Komunitas, Keperawatan Masyarakat, Keperawatan Keluarga"}]'::jsonb,
            4,
            'Ilmu kesehatan masyarakat masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '610.7346'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '610.7346',
            'Keperawatan Kesehatan Kerja, Keperawatan di Bidang Industri',
            NULL,
            '610.7346 Keperawatan Kesehatan Kerja, Keperawatan di Bidang Industri',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '610.734' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":4,"raw_title":"610.7346 Keperawatan Kesehatan Kerja, Keperawatan di Bidang Industri"}]'::jsonb,
            4,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '610.7349'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '610.7349',
            'Keperawatan Bencana Alam',
            NULL,
            '610.7349 Keperawatan Bencana Alam',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '610.734' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":4,"raw_title":"610.7349 Keperawatan Bencana Alam"}]'::jsonb,
            4,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '610.73068'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '610.73068',
            'Manajemen Keperawatan',
            NULL,
            '610.73068 Manajemen Keperawatan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '610.7306' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":3,"raw_title":"610.73068 Manajemen Keperawatan"}]'::jsonb,
            3,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '610.73069'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '610.73069',
            'Personalia Keperawatan',
            NULL,
            '610.73069 Personalia Keperawatan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '610.7306' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"},{"type":"note","text":"Tugas-tugas perawat masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":3,"raw_title":"610.73069 Personalia Keperawatan"}]'::jsonb,
            3,
            'Tugas-tugas perawat masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '610.73092'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '610.73092',
            'Perawat',
            NULL,
            '610.73092 Perawat',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '610.73' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"},{"type":"note","text":"Suster masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":4,"raw_title":"610.73092 Perawat"}]'::jsonb,
            4,
            'Suster masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '610.730692'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '610.730692',
            'Keperawatan Profesional',
            NULL,
            '610.730692 Keperawatan Profesional',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '610.73069' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"},{"type":"note","text":"Praktik keperawatan masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":3,"raw_title":"610.730692 Keperawatan Profesional"}]'::jsonb,
            3,
            'Praktik keperawatan masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '610.730699'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '610.730699',
            'Hubungan di Bidang Keperawatan, Komunikasi Keperawatan',
            NULL,
            '610.730699 Hubungan di Bidang Keperawatan, Komunikasi Keperawatan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '610.73069' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"},{"type":"note","text":"Hubungan antara perawat dengan pasien, hubungan antara perawat dengan publik masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":4,"raw_title":"610.730699 Hubungan di Bidang Keperawatan, Komunikasi Keperawatan"}]'::jsonb,
            4,
            'Hubungan antara perawat dengan pasien, hubungan antara perawat dengan publik masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '611.11'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '611.11',
            'Perikardium',
            NULL,
            '611.11 Perikardium',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '611.1' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"},{"type":"note","text":"Dinding jantung masuk ke kelas ini."},{"type":"exclusion_note","text":"Jangan digunakan untuk penyakit pada perikardium; kelaskan di 616.11."}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":6,"raw_title":"611.11 Perikardium"}]'::jsonb,
            6,
            'Dinding jantung masuk ke kelas ini.
Jangan digunakan untuk penyakit pada perikardium; kelaskan di 616.11.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '611.12'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '611.12',
            'Jantung',
            NULL,
            '611.12 Jantung',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '611.1' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"},{"type":"note","text":"Anatomi jantung masuk ke kelas ini."},{"type":"note","text":"Begitu juga ventrikel, aurikel, endokardium, miokardium."},{"type":"exclusion_note","text":"Jangan digunakan untuk penyakit pada endokardium; kelaskan di 616.11."},{"type":"exclusion_note","text":"Jangan digunakan untuk penyakit jantung; kelaskan di 616.12."}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":6,"raw_title":"611.12 Jantung"}]'::jsonb,
            6,
            'Anatomi jantung masuk ke kelas ini.
Begitu juga ventrikel, aurikel, endokardium, miokardium.
Jangan digunakan untuk penyakit pada endokardium; kelaskan di 616.11.
Jangan digunakan untuk penyakit jantung; kelaskan di 616.12.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '611.13'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '611.13',
            'Arteri, Pembuluh Nadi',
            NULL,
            '611.13 Arteri, Pembuluh Nadi',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '611.1' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"},{"type":"note","text":"Karya komprehensif tentang pembuluh darah, anatomi arteri masuk ke kelas ini."},{"type":"exclusion_note","text":"Jangan digunakan untuk penyakit pada endokardium; kelaskan di 616.11."},{"type":"exclusion_note","text":"Jangan digunakan untuk penyakit pada arteri; kelaskan di 616.13."}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":6,"raw_title":"611.13 Arteri, Pembuluh Nadi"}]'::jsonb,
            6,
            'Karya komprehensif tentang pembuluh darah, anatomi arteri masuk ke kelas ini.
Jangan digunakan untuk penyakit pada endokardium; kelaskan di 616.11.
Jangan digunakan untuk penyakit pada arteri; kelaskan di 616.13.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '611.14'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '611.14',
            'Vein, Pembuluh Vena',
            NULL,
            '611.14 Vein, Pembuluh Vena',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '611.1' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"},{"type":"note","text":"Anatomi vena masuk ke kelas ini."},{"type":"exclusion_note","text":"Jangan digunakan untuk penyakit pada pembuluh vena; kelaskan di 616.14."}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":6,"raw_title":"611.14 Vein, Pembuluh Vena"}]'::jsonb,
            6,
            'Anatomi vena masuk ke kelas ini.
Jangan digunakan untuk penyakit pada pembuluh vena; kelaskan di 616.14.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '611.15'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '611.15',
            'Kapiler, Pembuluh Kapiler',
            NULL,
            '611.15 Kapiler, Pembuluh Kapiler',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '611.1' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"},{"type":"note","text":"Anatomi kapiler, urat darah masuk ke kelas ini."},{"type":"exclusion_note","text":"Jangan digunakan untuk penyakit pada pembuluh kapiler; kelaskan di 616.14."}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":7,"raw_title":"611.15 Kapiler, Pembuluh Kapiler"}]'::jsonb,
            7,
            'Anatomi kapiler, urat darah masuk ke kelas ini.
Jangan digunakan untuk penyakit pada pembuluh kapiler; kelaskan di 616.14.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '611.018'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '611.018',
            'Histologi Manusia, Histologi Kedokteran',
            NULL,
            '611.018 Histologi Manusia, Histologi Kedokteran',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '611.01' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"},{"type":"note","text":"Histogenesis, histofisiologi, histopatologi, regenerasi jaringan masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":5,"raw_title":"611.018 Histologi Manusia, Histologi Kedokteran"}]'::jsonb,
            5,
            'Histogenesis, histofisiologi, histopatologi, regenerasi jaringan masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '611.21'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '611.21',
            'Hidung dan Sinus Paranasal',
            NULL,
            '611.21 Hidung dan Sinus Paranasal',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '611.2' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"},{"type":"note","text":"Anatomi hidung, rongga hidung masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":7,"raw_title":"611.21 Hidung dan Sinus Paranasal"}]'::jsonb,
            7,
            'Anatomi hidung, rongga hidung masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '611.22'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '611.22',
            'Laring, Pangkal Tenggorokan',
            NULL,
            '611.22 Laring, Pangkal Tenggorokan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '611.2' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"},{"type":"note","text":"Anatomi laring, kotak suara masuk ke kelas ini."},{"type":"note","text":"Begitu juga epiglotis/katup napas, glotis/celah suara, otot laring."}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":7,"raw_title":"611.22 Laring, Pangkal Tenggorokan"}]'::jsonb,
            7,
            'Anatomi laring, kotak suara masuk ke kelas ini.
Begitu juga epiglotis/katup napas, glotis/celah suara, otot laring.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '611.23'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '611.23',
            'Trakea, Batang Tenggorok dan Bronkus',
            NULL,
            '611.23 Trakea, Batang Tenggorok dan Bronkus',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '611.2' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"},{"type":"note","text":"Anatomi batang tenggorok dan bronkus, saluran pernapasan masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":7,"raw_title":"611.23 Trakea, Batang Tenggorok dan Bronkus"}]'::jsonb,
            7,
            'Anatomi batang tenggorok dan bronkus, saluran pernapasan masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '611.24'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '611.24',
            'Paru-paru',
            NULL,
            '611.24 Paru-paru',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '611.2' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"},{"type":"note","text":"Anatomi paru-paru masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":7,"raw_title":"611.24 Paru-paru"}]'::jsonb,
            7,
            'Anatomi paru-paru masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '611.25'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '611.25',
            'Pluera',
            NULL,
            '611.25 Pluera',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '611.2' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"},{"type":"note","text":"Anatomi plurea masuk ke kelas ini."},{"type":"note","text":"Begitu juga dinding bagian dalam dada, selaput dada."}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":7,"raw_title":"611.25 Pluera"}]'::jsonb,
            7,
            'Anatomi plurea masuk ke kelas ini.
Begitu juga dinding bagian dalam dada, selaput dada.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '611.26'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '611.26',
            'Diafragma',
            NULL,
            '611.26 Diafragma',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '611.2' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"},{"type":"note","text":"Anatomi diafragma masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":8,"raw_title":"611.26 Diafragma"}]'::jsonb,
            8,
            'Anatomi diafragma masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '611.27'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '611.27',
            'Mediastinum',
            NULL,
            '611.27 Mediastinum',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '611.2' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"},{"type":"note","text":"Anatomi mediastinum masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":8,"raw_title":"611.27 Mediastinum"}]'::jsonb,
            8,
            'Anatomi mediastinum masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '611.31'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '611.31',
            'Mulut',
            NULL,
            '611.31 Mulut',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '611.3' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"},{"type":"note","text":"Anatomi mulut masuk ke kelas ini."},{"type":"note","text":"Begitu juga lidah, gigi, langit-langit mulut, bibir, pipi, kelenjar ludah."}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":8,"raw_title":"611.31 Mulut"}]'::jsonb,
            8,
            'Anatomi mulut masuk ke kelas ini.
Begitu juga lidah, gigi, langit-langit mulut, bibir, pipi, kelenjar ludah.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '611.32'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '611.32',
            'Tekak, Faring, Amandel, Kerongkongan',
            NULL,
            '611.32 Tekak, Faring, Amandel, Kerongkongan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '611.3' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"},{"type":"note","text":"Anatomi tekak, anatomi faring,anatomi amandel,anatomi kerongkongan masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":8,"raw_title":"611.32 Tekak, Faring, Amandel, Kerongkongan"}]'::jsonb,
            8,
            'Anatomi tekak, anatomi faring,anatomi amandel,anatomi kerongkongan masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '611.33'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '611.33',
            'Perut',
            NULL,
            '611.33 Perut',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '611.3' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"},{"type":"note","text":"Karya komprehensif tentang organ gastrointestinal, anatomi perut masuk ke kelas ini."},{"type":"note","text":"Begitu juga lubang antara perut dan usus."}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":8,"raw_title":"611.33 Perut"}]'::jsonb,
            8,
            'Karya komprehensif tentang organ gastrointestinal, anatomi perut masuk ke kelas ini.
Begitu juga lubang antara perut dan usus.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '611.34'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '611.34',
            'Usus',
            NULL,
            '611.34 Usus',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '611.3' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"},{"type":"note","text":"Anatomi usus masuk ke kelas ini."},{"type":"note","text":"Begitu juga usus duabelas jari, usus halus, ujung usus halus, umbai cacing, kolon sigmoid,selaput perut, usus besar."}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":8,"raw_title":"611.34 Usus"}]'::jsonb,
            8,
            'Anatomi usus masuk ke kelas ini.
Begitu juga usus duabelas jari, usus halus, ujung usus halus, umbai cacing, kolon sigmoid,selaput perut, usus besar.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '611.35'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '611.35',
            'Pembuangan dan Anus',
            NULL,
            '611.35 Pembuangan dan Anus',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '611.3' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"},{"type":"note","text":"Anatomi anus masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":9,"raw_title":"611.35 Pembuangan dan Anus"}]'::jsonb,
            9,
            'Anatomi anus masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '611.36'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '611.36',
            'Saluran Bilier dan Hati',
            NULL,
            '611.36 Saluran Bilier dan Hati',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '611.3' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"},{"type":"note","text":"Anatomi saluran bilier, anatomi hati masuk ke kelas ini."},{"type":"note","text":"Begitu juga kantung empedu, saluran empedu."}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":9,"raw_title":"611.36 Saluran Bilier dan Hati"}]'::jsonb,
            9,
            'Anatomi saluran bilier, anatomi hati masuk ke kelas ini.
Begitu juga kantung empedu, saluran empedu.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '611.37'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '611.37',
            'Pankreas',
            NULL,
            '611.37 Pankreas',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '611.3' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"},{"type":"note","text":"Anatomi pankreas masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":9,"raw_title":"611.37 Pankreas"}]'::jsonb,
            9,
            'Anatomi pankreas masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '611.38'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '611.38',
            'Selaput Perut',
            NULL,
            '611.38 Selaput Perut',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '611.3' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"},{"type":"note","text":"Anatomi peritoneum masuk ke kelas ini."},{"type":"note","text":"Begitu juga mesentery, omentum."}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":9,"raw_title":"611.38 Selaput Perut"}]'::jsonb,
            9,
            'Anatomi peritoneum masuk ke kelas ini.
Begitu juga mesentery, omentum.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '611.41'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '611.41',
            'Sumsum Tulang dan Limpa Kecil',
            NULL,
            '611.41 Sumsum Tulang dan Limpa Kecil',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '611.4' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"},{"type":"note","text":"Anatomi sumsum tulang dan limpa kecil masuk ke kelas ini."},{"type":"note","text":"Karya komprehensif tentang anatomi hematopoietik masuk ke kelas ini."},{"type":"exclusion_note","text":"Jangan digunakan untuk anatomi tulang; kelaskan di 611.71."}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":9,"raw_title":"611.41 Sumsum Tulang dan Limpa Kecil"}]'::jsonb,
            9,
            'Anatomi sumsum tulang dan limpa kecil masuk ke kelas ini.
Karya komprehensif tentang anatomi hematopoietik masuk ke kelas ini.
Jangan digunakan untuk anatomi tulang; kelaskan di 611.71.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '611.42'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '611.42',
            'Sistem Limpa',
            NULL,
            '611.42 Sistem Limpa',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '611.4' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"},{"type":"note","text":"Anatomi limpa masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":9,"raw_title":"611.42 Sistem Limpa"}]'::jsonb,
            9,
            'Anatomi limpa masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '611.43'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '611.43',
            'Kelenjar Gondok',
            NULL,
            '611.43 Kelenjar Gondok',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '611.4' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"},{"type":"note","text":"Anatomi kelenjar gondok masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":10,"raw_title":"611.43 Kelenjar Gondok"}]'::jsonb,
            10,
            'Anatomi kelenjar gondok masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '611.44'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '611.44',
            'Kelenjar Tiroid, Kelenjar Paratiroid',
            NULL,
            '611.44 Kelenjar Tiroid, Kelenjar Paratiroid',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '611.4' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"},{"type":"note","text":"Anatomi kelenjar tiroid, anatomi tiroid kecil, anatomi kelenjar anak ginjal masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":10,"raw_title":"611.44 Kelenjar Tiroid, Kelenjar Paratiroid"}]'::jsonb,
            10,
            'Anatomi kelenjar tiroid, anatomi tiroid kecil, anatomi kelenjar anak ginjal masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '611.45'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '611.45',
            'Kelenjar Adrenalin',
            NULL,
            '611.45 Kelenjar Adrenalin',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '611.4' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"},{"type":"note","text":"Anatomi kelenjar adrenalin masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":10,"raw_title":"611.45 Kelenjar Adrenalin"}]'::jsonb,
            10,
            'Anatomi kelenjar adrenalin masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '611.46'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '611.46',
            'Kelenjar Getah Bening',
            NULL,
            '611.46 Kelenjar Getah Bening',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '611.4' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"},{"type":"note","text":"Anatomi kelenjar getah bening masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":10,"raw_title":"611.46 Kelenjar Getah Bening"}]'::jsonb,
            10,
            'Anatomi kelenjar getah bening masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '611.47'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '611.47',
            'Karotis, Kelenjar Pituitari, Kelenjar Lendir',
            NULL,
            '611.47 Karotis, Kelenjar Pituitari, Kelenjar Lendir',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '611.4' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"},{"type":"note","text":"Anatomi karotis, anatomi kelenjar pituitari, anatomi kelenjar lendir masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":10,"raw_title":"611.47 Karotis, Kelenjar Pituitari, Kelenjar Lendir"}]'::jsonb,
            10,
            'Anatomi karotis, anatomi kelenjar pituitari, anatomi kelenjar lendir masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '611.49'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '611.49',
            'Payudara, Buah Dada',
            NULL,
            '611.49 Payudara, Buah Dada',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '611.4' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"},{"type":"note","text":"Anatomi payudara masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":10,"raw_title":"611.49 Payudara, Buah Dada"}]'::jsonb,
            10,
            'Anatomi payudara masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '611.61'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '611.61',
            'Ginjal dan Saluran Kencing',
            NULL,
            '611.61 Ginjal dan Saluran Kencing',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '611.6' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"},{"type":"note","text":"Karya komprehensif tentang anatomi urinari, anatomi organ saluran kencing, anatomi ginjal masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":10,"raw_title":"611.61 Ginjal dan Saluran Kencing"}]'::jsonb,
            10,
            'Karya komprehensif tentang anatomi urinari, anatomi organ saluran kencing, anatomi ginjal masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '611.62'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '611.62',
            'Kandung Kemih dan Uretra',
            NULL,
            '611.62 Kandung Kemih dan Uretra',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '611.6' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"},{"type":"note","text":"Anatomi kandung kemih dan uretra masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":11,"raw_title":"611.62 Kandung Kemih dan Uretra"}]'::jsonb,
            11,
            'Anatomi kandung kemih dan uretra masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '611.63'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '611.63',
            'Testis, Prostat, Skrotum',
            NULL,
            '611.63 Testis, Prostat, Skrotum',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '611.6' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"},{"type":"note","text":"Karya komprehensif tentang organ genetalia laki-laki, organ kelamin pria masuk ke kelas ini."},{"type":"note","text":"Begitu juga buah pelir, kelenjar saluran kencing."}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":11,"raw_title":"611.63 Testis, Prostat, Skrotum"}]'::jsonb,
            11,
            'Karya komprehensif tentang organ genetalia laki-laki, organ kelamin pria masuk ke kelas ini.
Begitu juga buah pelir, kelenjar saluran kencing.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '611.64'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '611.64',
            'Penis',
            NULL,
            '611.64 Penis',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '611.6' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"},{"type":"note","text":"Anatomi penis masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":11,"raw_title":"611.64 Penis"}]'::jsonb,
            11,
            'Anatomi penis masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '611.65'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '611.65',
            'Ovarium, Indung Telur, Saluran Indung Telur',
            NULL,
            '611.65 Ovarium, Indung Telur, Saluran Indung Telur',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '611.6' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"},{"type":"note","text":"Karya komprehensif tentang organ genetalia perempuan, organ kelamin wanita masuk ke kelas ini."},{"type":"exclusion_note","text":"Jangan digunakan untuk penyakit pada indung telur; kelaskan di 618.11."},{"type":"exclusion_note","text":"Jangan digunakan untuk penyakit pada saluran indung telur; kelaskan di 618.12."}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":11,"raw_title":"611.65 Ovarium, Indung Telur, Saluran Indung Telur"}]'::jsonb,
            11,
            'Karya komprehensif tentang organ genetalia perempuan, organ kelamin wanita masuk ke kelas ini.
Jangan digunakan untuk penyakit pada indung telur; kelaskan di 618.11.
Jangan digunakan untuk penyakit pada saluran indung telur; kelaskan di 618.12.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '611.66'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '611.66',
            'Rahim, Kandungan',
            NULL,
            '611.66 Rahim, Kandungan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '611.6' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"},{"type":"note","text":"Anatomi rahim masuk ke kelas ini."},{"type":"note","text":"Begitu juga serviks/mulut rahim."},{"type":"exclusion_note","text":"Jangan digunakan untuk penyakit pada rahim dan mulut rahim; kelaskan di 618.14."}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":11,"raw_title":"611.66 Rahim, Kandungan"}]'::jsonb,
            11,
            'Anatomi rahim masuk ke kelas ini.
Begitu juga serviks/mulut rahim.
Jangan digunakan untuk penyakit pada rahim dan mulut rahim; kelaskan di 618.14.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '611.67'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '611.67',
            'Vagina, Selaput Dara, Vulva',
            NULL,
            '611.67 Vagina, Selaput Dara, Vulva',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '611.6' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"},{"type":"note","text":"Anatomi vagina masuk ke kelas ini."},{"type":"exclusion_note","text":"Jangan digunakan untuk penyakit pada vagina dan vulva; kelaskan di 618.15."}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":11,"raw_title":"611.67 Vagina, Selaput Dara, Vulva"}]'::jsonb,
            11,
            'Anatomi vagina masuk ke kelas ini.
Jangan digunakan untuk penyakit pada vagina dan vulva; kelaskan di 618.15.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '611.71'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '611.71',
            'Tulang',
            NULL,
            '611.71 Tulang',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '611.7' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"},{"type":"note","text":"Tengkorak, kerangka, anatomi tulang masuk ke kelas ini."},{"type":"note","text":"Begitu juga tulang tarsal, tulang metatarsal."}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":12,"raw_title":"611.71 Tulang"}]'::jsonb,
            12,
            'Tengkorak, kerangka, anatomi tulang masuk ke kelas ini.
Begitu juga tulang tarsal, tulang metatarsal.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '611.72'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '611.72',
            'Sendi dan Ligamen',
            NULL,
            '611.72 Sendi dan Ligamen',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '611.7' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"},{"type":"note","text":"Persendian, anatomi persendian, anatomi ligamen masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":12,"raw_title":"611.72 Sendi dan Ligamen"}]'::jsonb,
            12,
            'Persendian, anatomi persendian, anatomi ligamen masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '611.73'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '611.73',
            'Otot',
            NULL,
            '611.73 Otot',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '611.7' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"},{"type":"note","text":"Anatomi otot masuk ke kelas ini."},{"type":"note","text":"Begitu juga otot abdomen, otot pelvis."}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":12,"raw_title":"611.73 Otot"}]'::jsonb,
            12,
            'Anatomi otot masuk ke kelas ini.
Begitu juga otot abdomen, otot pelvis.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '611.74'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '611.74',
            'Jaringan Penyambung, Jaringan Ikat',
            NULL,
            '611.74 Jaringan Penyambung, Jaringan Ikat',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '611.7' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"},{"type":"note","text":"Anatomi jaringan penyambung masuk ke kelas ini."},{"type":"note","text":"Begitu juga tendon."}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":12,"raw_title":"611.74 Jaringan Penyambung, Jaringan Ikat"}]'::jsonb,
            12,
            'Anatomi jaringan penyambung masuk ke kelas ini.
Begitu juga tendon.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '611.77'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '611.77',
            'Integumen',
            NULL,
            '611.77 Integumen',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '611.7' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"},{"type":"note","text":"Anatomi integumen masuk ke kelas ini."},{"type":"exclusion_note","text":"Jangan digunakan untuk sistem integumen; kelaskan di 612.79."},{"type":"exclusion_note","text":"Jangan digunakan untuk penyakit pada integumen; kelaskan di 616.5."},{"type":"exclusion_note","text":"Jangan digunakan untuk bedah pada integumen; kelaskan di 617.477."}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":12,"raw_title":"611.77 Integumen"}]'::jsonb,
            12,
            'Anatomi integumen masuk ke kelas ini.
Jangan digunakan untuk sistem integumen; kelaskan di 612.79.
Jangan digunakan untuk penyakit pada integumen; kelaskan di 616.5.
Jangan digunakan untuk bedah pada integumen; kelaskan di 617.477.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '611.78'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '611.78',
            'Rambut dan Kuku',
            NULL,
            '611.78 Rambut dan Kuku',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '611.7' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"},{"type":"note","text":"Anatomi rambut dan kuku masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":13,"raw_title":"611.78 Rambut dan Kuku"}]'::jsonb,
            13,
            'Anatomi rambut dan kuku masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '611.81'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '611.81',
            'Otak, Sistem Saraf Pusat',
            NULL,
            '611.81 Otak, Sistem Saraf Pusat',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '611.8' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"},{"type":"note","text":"Anatomi otak, anatomi sistem saraf pusat masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":13,"raw_title":"611.81 Otak, Sistem Saraf Pusat"}]'::jsonb,
            13,
            'Anatomi otak, anatomi sistem saraf pusat masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '611.82'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '611.82',
            'Saraf Tulang Belakang',
            NULL,
            '611.82 Saraf Tulang Belakang',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '611.8' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"},{"type":"note","text":"Anatomi saraf tulang belakang masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":13,"raw_title":"611.82 Saraf Tulang Belakang"}]'::jsonb,
            13,
            'Anatomi saraf tulang belakang masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '611.83'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '611.83',
            'Simpul Saraf',
            NULL,
            '611.83 Simpul Saraf',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '611.8' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"},{"type":"note","text":"Anatomi simpul saraf masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":13,"raw_title":"611.83 Simpul Saraf"}]'::jsonb,
            13,
            'Anatomi simpul saraf masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '611.84'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '611.84',
            'Mata',
            NULL,
            '611.84 Mata',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '611.8' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"},{"type":"note","text":"Anatomi mata masuk ke kelas ini."},{"type":"exclusion_note","text":"Jangan digunakan untuk fisiologi mata; kelaskan di 612.84."},{"type":"exclusion_note","text":"Jangan digunakan untuk ilmu kedokteran mata dan penyakit mata; kelaskan di 617.7."}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":13,"raw_title":"611.84 Mata"}]'::jsonb,
            13,
            'Anatomi mata masuk ke kelas ini.
Jangan digunakan untuk fisiologi mata; kelaskan di 612.84.
Jangan digunakan untuk ilmu kedokteran mata dan penyakit mata; kelaskan di 617.7.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '611.85'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '611.85',
            'Telinga',
            NULL,
            '611.85 Telinga',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '611.8' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"},{"type":"note","text":"Anatomi telinga masuk ke kelas ini."},{"type":"exclusion_note","text":"Jangan digunakan untuk fisiologi telinga; kelaskan di 612.85."},{"type":"exclusion_note","text":"Jangan digunakan untuk penyakit THT; kelaskan di 617.51."},{"type":"exclusion_note","text":"Jangan digunakan untuk ilmu penyakit telinga dan gangguan pada telinga; kelaskan di 617.8."}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":13,"raw_title":"611.85 Telinga"}]'::jsonb,
            13,
            'Anatomi telinga masuk ke kelas ini.
Jangan digunakan untuk fisiologi telinga; kelaskan di 612.85.
Jangan digunakan untuk penyakit THT; kelaskan di 617.51.
Jangan digunakan untuk ilmu penyakit telinga dan gangguan pada telinga; kelaskan di 617.8.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '611.86'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '611.86',
            'Organ Penciuman',
            NULL,
            '611.86 Organ Penciuman',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '611.8' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":14,"raw_title":"611.86 Organ Penciuman"}]'::jsonb,
            14,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '611.87'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '611.87',
            'Organ Pengecap',
            NULL,
            '611.87 Organ Pengecap',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '611.8' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":14,"raw_title":"611.87 Organ Pengecap"}]'::jsonb,
            14,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '611.88'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '611.88',
            'Organ Perasa dan Peraba',
            NULL,
            '611.88 Organ Perasa dan Peraba',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '611.8' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":14,"raw_title":"611.88 Organ Perasa dan Peraba"}]'::jsonb,
            14,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '611.91'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '611.91',
            'Kepala',
            NULL,
            '611.91 Kepala',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '611.9' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"},{"type":"note","text":"Anatomi kepala masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":14,"raw_title":"611.91 Kepala"}]'::jsonb,
            14,
            'Anatomi kepala masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '611.92'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '611.92',
            'Wajah',
            NULL,
            '611.92 Wajah',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '611.9' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"},{"type":"note","text":"Anatomi wajah masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":14,"raw_title":"611.92 Wajah"}]'::jsonb,
            14,
            'Anatomi wajah masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '611.93'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '611.93',
            'Leher',
            NULL,
            '611.93 Leher',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '611.9' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"},{"type":"note","text":"Anatomi leher masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":14,"raw_title":"611.93 Leher"}]'::jsonb,
            14,
            'Anatomi leher masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '611.94'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '611.94',
            'Thoraks, Dada, Rongga Dada',
            NULL,
            '611.94 Thoraks, Dada, Rongga Dada',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '611.9' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"},{"type":"note","text":"Anatomi thoraks masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":14,"raw_title":"611.94 Thoraks, Dada, Rongga Dada"}]'::jsonb,
            14,
            'Anatomi thoraks masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '611.95'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '611.95',
            'Abdomen',
            NULL,
            '611.95 Abdomen',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '611.9' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"},{"type":"note","text":"Anatomi abdomen, anatomi organ dalam masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":14,"raw_title":"611.95 Abdomen"}]'::jsonb,
            14,
            'Anatomi abdomen, anatomi organ dalam masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '611.96'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '611.96',
            'Pinggang, Selangkangan, Pinggul',
            NULL,
            '611.96 Pinggang, Selangkangan, Pinggul',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '611.9' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"},{"type":"note","text":"Anatomi pinggang, selangkangan, pinggul masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":14,"raw_title":"611.96 Pinggang, Selangkangan, Pinggul"}]'::jsonb,
            14,
            'Anatomi pinggang, selangkangan, pinggul masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '611.97'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '611.97',
            'Tangan',
            NULL,
            '611.97 Tangan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '611.9' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"},{"type":"note","text":"Anatomi tangan masuk ke kelas ini."},{"type":"note","text":"Begitu juga lengan, bahu."}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":15,"raw_title":"611.97 Tangan"}]'::jsonb,
            15,
            'Anatomi tangan masuk ke kelas ini.
Begitu juga lengan, bahu.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '611.98'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '611.98',
            'Kaki',
            NULL,
            '611.98 Kaki',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '611.9' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"},{"type":"note","text":"Anatomi kaki masuk ke kelas ini."},{"type":"note","text":"Begitu juga tugkai."},{"type":"note","text":"Fisiologi Manusia"}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":15,"raw_title":"611.98 Kaki"}]'::jsonb,
            15,
            'Anatomi kaki masuk ke kelas ini.
Begitu juga tugkai.
Fisiologi Manusia'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '611.0181'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '611.0181',
            'Sitologi Manusia, Biologi Sel',
            NULL,
            '611.0181 Sitologi Manusia, Biologi Sel',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '611.018' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":5,"raw_title":"611.0181 Sitologi Manusia, Biologi Sel"}]'::jsonb,
            5,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '611.0182'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '611.0182',
            'Jaringan Ikat',
            NULL,
            '611.0182 Jaringan Ikat',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '611.018' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":5,"raw_title":"611.0182 Jaringan Ikat"}]'::jsonb,
            5,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '611.0187'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '611.0187',
            'Jaringan Epitel',
            NULL,
            '611.0187 Jaringan Epitel',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '611.018' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":5,"raw_title":"611.0187 Jaringan Epitel"}]'::jsonb,
            5,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '611.01826'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '611.01826',
            'Sel Jaringan Ikat',
            NULL,
            '611.01826 Sel Jaringan Ikat',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '611.0182' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":5,"raw_title":"611.01826 Sel Jaringan Ikat"}]'::jsonb,
            5,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '611.01827'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '611.01827',
            'Jaringan Adiposa dan Adiposit',
            NULL,
            '611.01827 Jaringan Adiposa dan Adiposit',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '611.0182' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"},{"type":"note","text":"Sel lemak masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":5,"raw_title":"611.01827 Jaringan Adiposa dan Adiposit"}]'::jsonb,
            5,
            'Sel lemak masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '611.01876'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '611.01876',
            'Sel Epitel',
            NULL,
            '611.01876 Sel Epitel',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '611.0187' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"},{"type":"note","text":"Anatomi Manusia"}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":6,"raw_title":"611.01876 Sel Epitel"}]'::jsonb,
            6,
            'Anatomi Manusia'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '611.018115'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '611.018115',
            'Sitopatologi',
            NULL,
            '611.018115 Sitopatologi',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '611.0181' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"},{"type":"note","text":"Sitopatologi: studi mengenai perubahan yang disebabkan oleh penyakit pada tingkat sel."}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":5,"raw_title":"611.018115 Sitopatologi"}]'::jsonb,
            5,
            'Sitopatologi: studi mengenai perubahan yang disebabkan oleh penyakit pada tingkat sel.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '611.018166'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '611.018166',
            'DNA Manusia',
            NULL,
            '611.018166 DNA Manusia',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '611.0181' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"},{"type":"note","text":"Topologi DNA, kode genetik manunsia, gen manusia masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":5,"raw_title":"611.018166 DNA Manusia"}]'::jsonb,
            5,
            'Topologi DNA, kode genetik manunsia, gen manusia masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '611.018167'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '611.018167',
            'Kromosom',
            NULL,
            '611.018167 Kromosom',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '611.0181' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"},{"type":"note","text":"Kromosom manusia masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":5,"raw_title":"611.018167 Kromosom"}]'::jsonb,
            5,
            'Kromosom manusia masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    RAISE NOTICE 'DDC 610–611 (Kedokteran & Anatomi Manusia) Selesai: % baru dimasukkan, % dilewati.', v_inserted_count, v_skipped_count;
END $$;
