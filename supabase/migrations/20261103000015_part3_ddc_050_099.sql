-- ====================================================================
-- Maktabah Elektronik — Bagian 3 (Entri 457-685)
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

    -- 3. Impor Baris demi Baris
    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '098.11'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '098.11',
            'Buku yang Dilarang oleh Otoritas Keagamaan',
            NULL,
            '098.11 Buku yang Dilarang oleh Otoritas Keagamaan',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '098.1' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Buku Langka"}]'::jsonb,
            '[{"pdf_file":"Kelas 090-099.pdf","pdf_page":3,"raw_title":"098.11 Buku yang Dilarang oleh Otoritas Keagamaan"}]'::jsonb,
            3,
            'Buku Langka'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '098.12'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '098.12',
            'Buku yang Dilarang oleh Pemerintah',
            NULL,
            '098.12 Buku yang Dilarang oleh Pemerintah',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '098.1' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Buku Langka"},{"type":"note","text":"Buku yang dilarang oleh penguasa masuk ke kelas ini."}]'::jsonb,
            '[{"pdf_file":"Kelas 090-099.pdf","pdf_page":3,"raw_title":"098.12 Buku yang Dilarang oleh Pemerintah"}]'::jsonb,
            3,
            'Buku Langka
Buku yang dilarang oleh penguasa masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '098.3'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '098.3',
            'Pemalsuan Buku, Penipuan Buku, Buku Palsu, Buku Hoax',
            NULL,
            '098.3 Pemalsuan Buku, Penipuan Buku, Buku Palsu, Buku Hoax',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '098' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Buku Langka"},{"type":"note","text":"Buku Istimewa karena Berformat Khusus"}]'::jsonb,
            '[{"pdf_file":"Kelas 090-099.pdf","pdf_page":3,"raw_title":"098.3 Pemalsuan Buku, Penipuan Buku, Buku Palsu, Buku Hoax"}]'::jsonb,
            3,
            'Buku Langka
Buku Istimewa karena Berformat Khusus'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '001.433'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '001.433',
            'Riset Penelitian Deskriptif',
            'Descriptive Research',
            '001.433 Descriptive Research/Riset Penelitian Deskriptif',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '001.43' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"scope_note","text":"Kelaskan di sini metode pengumpulan data, riset deskriptif"},{"type":"inclusion_note","text":"Termasuk studi kasus, teknik sampling, teknik survei, metode kuesioner, metode observasi, metode interviu/wawancara"},{"type":"see_also","text":"Lihat juga 080 untuk kumpulan wawancara"}]'::jsonb,
            '[{"pdf_file":"Kelas 000-009.pdf","pdf_page":1,"raw_title":"001.433 Descriptive Research/Riset Penelitian Deskriptif"}]'::jsonb,
            1,
            'Kelaskan di sini metode pengumpulan data, riset deskriptif
Termasuk studi kasus, teknik sampling, teknik survei, metode kuesioner, metode observasi, metode interviu/wawancara
Lihat juga 080 untuk kumpulan wawancara'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '001.434'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '001.434',
            'Riset Penelitian Eksperimental',
            'Experimental Methods',
            '001.434 Experimental Methods/Riset Penelitian Eksperimental',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '001.43' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"scope_note","text":"Kelaskan di sini metode riset eksperimen"},{"type":"see_also","text":"Lihat juga 519.57 untuk desain eksperimen ditinjau dari matematika"}]'::jsonb,
            '[{"pdf_file":"Kelas 000-009.pdf","pdf_page":1,"raw_title":"001.434 Experimental Methods/Riset Penelitian Eksperimental"}]'::jsonb,
            1,
            'Kelaskan di sini metode riset eksperimen
Lihat juga 519.57 untuk desain eksperimen ditinjau dari matematika'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '001.942'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '001.942',
            'Benda Terbang Tidak Dikenal, Piring Terbang',
            'Unidentified Fliying Objects, UFO',
            '001.942 Unidentified Fliying Objects, UFO/Benda Terbang Tidak Dikenal, Piring Terbang',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '001.94' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"scope_note","text":"Kelaskan di sini alien, makhluk luar angkasa"},{"type":"see_also","text":"Lihat juga 999 untuk sejarah dunia extraterrestrial"}]'::jsonb,
            '[{"pdf_file":"Kelas 000-009.pdf","pdf_page":1,"raw_title":"001.942 Unidentified Fliying Objects, UFO/Benda Terbang Tidak Dikenal, Piring Terbang"}]'::jsonb,
            1,
            'Kelaskan di sini alien, makhluk luar angkasa
Lihat juga 999 untuk sejarah dunia extraterrestrial'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '001.944'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '001.944',
            'Monster',
            'Monsters',
            '001.944 Monsters/Monster',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '001.94' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"scope_note","text":"Kelaskan di sini yeti/manusia salju, monster Loch Ness"}]'::jsonb,
            '[{"pdf_file":"Kelas 000-009.pdf","pdf_page":1,"raw_title":"001.944 Monsters/Monster"}]'::jsonb,
            1,
            'Kelaskan di sini yeti/manusia salju, monster Loch Ness'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '002.074'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '002.074',
            'Pameran Buku',
            'Ehibits Book',
            '002.074 Ehibits Book/Pameran Buku',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '002' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"see_also","text":"Lihat juga 022.4 untuk rak buku"}]'::jsonb,
            '[{"pdf_file":"Kelas 000-009.pdf","pdf_page":3,"raw_title":"002.074 Ehibits Book/Pameran Buku"}]'::jsonb,
            3,
            'Lihat juga 022.4 untuk rak buku'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '002.075'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '002.075',
            'Koleksi Buku',
            'Book Collecting',
            '002.075 Book Collecting/Koleksi Buku',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '002' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"see_also","text":"Lihat juga 022.4 untuk rak buku perpustakaan"},{"type":"see_also","text":"Lihat juga 025.2 untuk pengembangan koleksi perpustakaan"},{"type":"see_also","text":"Lihat juga 070.5 untuk klub buku"}]'::jsonb,
            '[{"pdf_file":"Kelas 000-009.pdf","pdf_page":3,"raw_title":"002.075 Book Collecting/Koleksi Buku"}]'::jsonb,
            3,
            'Lihat juga 022.4 untuk rak buku perpustakaan
Lihat juga 025.2 untuk pengembangan koleksi perpustakaan
Lihat juga 070.5 untuk klub buku'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '004.019'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '004.019',
            'Prinsip Psikologis dalam Ilmu Komputer',
            'Psychological Principles',
            '004.019 Psychological Principles/Prinsip Psikologis dalam Ilmu Komputer',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '004.01' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sytems (Sistem)"},{"type":"scope_note","text":"Kelaskan di sini interaksi antara manusia dengan komputer"}]'::jsonb,
            '[{"pdf_file":"Kelas 000-009.pdf","pdf_page":6,"raw_title":"004.019 Psychological Principles/Prinsip Psikologis dalam Ilmu Komputer"}]'::jsonb,
            6,
            'Sytems (Sistem)
Kelaskan di sini interaksi antara manusia dengan komputer'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '004.021'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '004.021',
            'Statistik Komputer',
            'Statistics of Computer',
            '004.021 Statistics of Computer/Statistik Komputer',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '004' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sytems (Sistem)"},{"type":"exclusion_note","text":"Jangan gunakan untuk perangkat lunak statistik; kelaskan di nomor 005.55"}]'::jsonb,
            '[{"pdf_file":"Kelas 000-009.pdf","pdf_page":6,"raw_title":"004.021 Statistics of Computer/Statistik Komputer"}]'::jsonb,
            6,
            'Sytems (Sistem)
Jangan gunakan untuk perangkat lunak statistik; kelaskan di nomor 005.55'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '004.025'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '004.025',
            'Direktori Komputer',
            'Directories of Computer',
            '004.025 Directories of Computer/Direktori Komputer',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '004' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sytems (Sistem)"}]'::jsonb,
            '[{"pdf_file":"Kelas 000-009.pdf","pdf_page":6,"raw_title":"004.025 Directories of Computer/Direktori Komputer"}]'::jsonb,
            6,
            'Sytems (Sistem)'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '004.028'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '004.028',
            'Teknik, Prosedur, Alat-alat, Perlengkapan, Bahan-bahan dalam Ilmu Komputer',
            'Auxiliary Techniques of Computer Science',
            '004.028 Auxiliary Techniques of Computer Science/Teknik, Prosedur, Alat-alat, Perlengkapan, Bahan-bahan dalam Ilmu Komputer',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '004' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sytems (Sistem)"}]'::jsonb,
            '[{"pdf_file":"Kelas 000-009.pdf","pdf_page":7,"raw_title":"004.028 Auxiliary Techniques of Computer Science/Teknik, Prosedur, Alat-alat, Perlengkapan, Bahan-bahan dalam Ilmu Komputer"}]'::jsonb,
            7,
            'Sytems (Sistem)'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '004.066'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '004.066',
            'Organisasi Komputer',
            'Computer Organizations',
            '004.066 Computer Organizations/Organisasi Komputer',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '004' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sytems (Sistem)"}]'::jsonb,
            '[{"pdf_file":"Kelas 000-009.pdf","pdf_page":7,"raw_title":"004.066 Computer Organizations/Organisasi Komputer"}]'::jsonb,
            7,
            'Sytems (Sistem)'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '004.068'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '004.068',
            'Manajemen Komputer',
            'Computer Management',
            '004.068 Computer Management/Manajemen Komputer',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '004' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sytems (Sistem)"}]'::jsonb,
            '[{"pdf_file":"Kelas 000-009.pdf","pdf_page":7,"raw_title":"004.068 Computer Management/Manajemen Komputer"}]'::jsonb,
            7,
            'Sytems (Sistem)'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '004.072'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '004.072',
            'Riset Penelitian Ilmu Komputer, Riset Penelitian Teknik Informatika',
            'Research of Computer',
            '004.072 Research of Computer/Riset Penelitian Ilmu Komputer, Riset Penelitian Teknik Informatika',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '004.07' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sytems (Sistem)"},{"type":"scope_note","text":"Kelaskan di sini eksperimen komputer, eksperimen teknik informatika"}]'::jsonb,
            '[{"pdf_file":"Kelas 000-009.pdf","pdf_page":7,"raw_title":"004.072 Research of Computer/Riset Penelitian Ilmu Komputer, Riset Penelitian Teknik Informatika"}]'::jsonb,
            7,
            'Sytems (Sistem)
Kelaskan di sini eksperimen komputer, eksperimen teknik informatika'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '004.082'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '004.082',
            'Komputer untuk Wanita, Komputer untuk Perempuan',
            'Computer for Women',
            '004.082 Computer for Women/Komputer untuk Wanita, Komputer untuk Perempuan',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '004.08' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sytems (Sistem)"},{"type":"scope_note","text":"Kelaskan di sini komputer untuk ibu-ibu"}]'::jsonb,
            '[{"pdf_file":"Kelas 000-009.pdf","pdf_page":8,"raw_title":"004.082 Computer for Women/Komputer untuk Wanita, Komputer untuk Perempuan"}]'::jsonb,
            8,
            'Sytems (Sistem)
Kelaskan di sini komputer untuk ibu-ibu'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '004.083'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '004.083',
            'Komputer untuk Remaja, Komputer untuk Anak-Anak',
            'Computer for Young People',
            '004.083 Computer for Young People/Komputer untuk Remaja, Komputer untuk Anak-Anak',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '004.08' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sytems (Sistem)"}]'::jsonb,
            '[{"pdf_file":"Kelas 000-009.pdf","pdf_page":8,"raw_title":"004.083 Computer for Young People/Komputer untuk Remaja, Komputer untuk Anak-Anak"}]'::jsonb,
            8,
            'Sytems (Sistem)'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '004.087'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '004.087',
            'Komputer untuk Disabilitas, Komputer untuk Difabel',
            'Computer for Disabilities People',
            '004.087 Computer for Disabilities People/Komputer untuk Disabilitas, Komputer untuk Difabel',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '004.08' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sytems (Sistem)"},{"type":"scope_note","text":"Kelaskan di sini komputer untuk penyandang cacat"}]'::jsonb,
            '[{"pdf_file":"Kelas 000-009.pdf","pdf_page":8,"raw_title":"004.087 Computer for Disabilities People/Komputer untuk Disabilitas, Komputer untuk Difabel"}]'::jsonb,
            8,
            'Sytems (Sistem)
Kelaskan di sini komputer untuk penyandang cacat'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '004.092'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '004.092',
            'Ahli Komputer',
            'Person in Computer',
            '004.092 Person in Computer/Ahli Komputer',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '004.09' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sytems (Sistem)"},{"type":"note","text":"Nomor opsional: 920.9004 biografi ahli komputer"},{"type":"see_also","text":"Lihat juga 005.1092 untuk programmer komputer"},{"type":"see_also","text":"Lihat juga 920.90051 untuk biografi programmer komputer"},{"type":"note","text":"General Works on Specific Types of Computers (Karya Umum tentang Tipe-tipe Khusus Komputer)"}]'::jsonb,
            '[{"pdf_file":"Kelas 000-009.pdf","pdf_page":8,"raw_title":"004.092 Person in Computer/Ahli Komputer"}]'::jsonb,
            8,
            'Sytems (Sistem)
Nomor opsional: 920.9004 biografi ahli komputer
Lihat juga 005.1092 untuk programmer komputer
Lihat juga 920.90051 untuk biografi programmer komputer
General Works on Specific Types of Computers (Karya Umum tentang Tipe-tipe Khusus Komputer)'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '004.652'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '004.652',
            'Jaringan Peer to Peer',
            'Peer tot Peer Architecture Networks, P2P',
            '004.652 Peer tot Peer Architecture Networks, P2P/Jaringan Peer to Peer',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '004.65' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sytems (Sistem)"}]'::jsonb,
            '[{"pdf_file":"Kelas 000-009.pdf","pdf_page":11,"raw_title":"004.652 Peer tot Peer Architecture Networks, P2P/Jaringan Peer to Peer"}]'::jsonb,
            11,
            'Sytems (Sistem)'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '004.678'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '004.678',
            'Internet',
            'Internet, World Wide Web',
            '004.678 Internet, World Wide Web/Internet',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '004.67' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sytems (Sistem)"},{"type":"scope_note","text":"Kelaskan di sini karya interdisipliner tentang internet"},{"type":"inclusion_note","text":"Termasuk extranet/ekstranet, website, situs web internet, http, domain, portal web"},{"type":"inclusion_note","text":"Termasuk mesin pencari (contoh: Google, Bing, Altavista, Ask)"},{"type":"inclusion_note","text":"Termasuk internet browser (contoh: Google Chrome, Mozilla Firefox, Opera, Internet Explorer, Edge)"},{"type":"exclusion_note","text":"Jangan gunakan untuk web design; kelaskan di nomor 006.7"},{"type":"see_also","text":"Lihat juga 025.0422 untuk situs web perpustakaan"},{"type":"see_also","text":"Lihat juga 025.04252 untuk mesin pencari ditinjau dari perpustakaan dan ilmu informasi"}]'::jsonb,
            '[{"pdf_file":"Kelas 000-009.pdf","pdf_page":12,"raw_title":"004.678 Internet, World Wide Web/Internet"}]'::jsonb,
            12,
            'Sytems (Sistem)
Kelaskan di sini karya interdisipliner tentang internet
Termasuk extranet/ekstranet, website, situs web internet, http, domain, portal web
Termasuk mesin pencari (contoh: Google, Bing, Altavista, Ask)
Termasuk internet browser (contoh: Google Chrome, Mozilla Firefox, Opera, Internet Explorer, Edge)
Jangan gunakan untuk web design; kelaskan di nomor 006.7
Lihat juga 025.0422 untuk situs web perpustakaan
Lihat juga 025.04252 untuk mesin pencari ditinjau dari perpustakaan dan ilmu informasi'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '004.682'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '004.682',
            'Intranet',
            'Intranets',
            '004.682 Intranets/Intranet',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '004.68' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sytems (Sistem)"}]'::jsonb,
            '[{"pdf_file":"Kelas 000-009.pdf","pdf_page":12,"raw_title":"004.682 Intranets/Intranet"}]'::jsonb,
            12,
            'Sytems (Sistem)'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '004.692'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '004.692',
            'Surat Elektronik, Surel',
            'Electronic Mail, E-mail',
            '004.692 Electronic Mail, E-mail/Surat Elektronik, Surel',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '004.6' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sytems (Sistem)"},{"type":"scope_note","text":"Kelaskan di sini Yahoo Mail, Gmail, Hotmail, dan lain-lain"}]'::jsonb,
            '[{"pdf_file":"Kelas 000-009.pdf","pdf_page":12,"raw_title":"004.692 Electronic Mail, E-mail/Surat Elektronik, Surel"}]'::jsonb,
            12,
            'Sytems (Sistem)
Kelaskan di sini Yahoo Mail, Gmail, Hotmail, dan lain-lain'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '004.693'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '004.693',
            'Grup Diskusi di Internet',
            'Internet Discussion Group',
            '004.693 Internet Discussion Group/Grup Diskusi di Internet',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '004.6' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sytems (Sistem)"},{"type":"scope_note","text":"Kelaskan di sini chatting, chat group, electronic mailing list, yahoo group, dan lain-lain"}]'::jsonb,
            '[{"pdf_file":"Kelas 000-009.pdf","pdf_page":12,"raw_title":"004.693 Internet Discussion Group/Grup Diskusi di Internet"}]'::jsonb,
            12,
            'Sytems (Sistem)
Kelaskan di sini chatting, chat group, electronic mailing list, yahoo group, dan lain-lain'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '004.695'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '004.695',
            'Telepon Internet',
            'Internet Telephony',
            '004.695 Internet Telephony/Telepon Internet',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '004.6' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sytems (Sistem)"},{"type":"see_also","text":"Lihat juga 384.53 untuk telepon tanpa kabel"},{"type":"see_also","text":"Lihat juga 384.6 untuk karya komprehensif tentang telepon"},{"type":"see_also","text":"Lihat juga 621.385 untuk teknik telefoni"}]'::jsonb,
            '[{"pdf_file":"Kelas 000-009.pdf","pdf_page":12,"raw_title":"004.695 Internet Telephony/Telepon Internet"}]'::jsonb,
            12,
            'Sytems (Sistem)
Lihat juga 384.53 untuk telepon tanpa kabel
Lihat juga 384.6 untuk karya komprehensif tentang telepon
Lihat juga 621.385 untuk teknik telefoni'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '005.019'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '005.019',
            'Prinsip Psikologi Program Komputer, Kegunaan Program Komputer',
            'Psychological Principles and Usability Computer Programming',
            '005.019 Psychological Principles and Usability Computer Programming/Prinsip Psikologi Program Komputer, Kegunaan Program Komputer',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '005' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sytems (Sistem)"}]'::jsonb,
            '[{"pdf_file":"Kelas 000-009.pdf","pdf_page":13,"raw_title":"005.019 Psychological Principles and Usability Computer Programming/Prinsip Psikologi Program Komputer, Kegunaan Program Komputer"}]'::jsonb,
            13,
            'Sytems (Sistem)'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '005.101'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '005.101',
            'Filsafat dan Teori Pemrograman Komputer',
            'Philosophy and Theory of Computer Programming',
            '005.101 Philosophy and Theory of Computer Programming/Filsafat dan Teori Pemrograman Komputer',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '005.1' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sytems (Sistem)"}]'::jsonb,
            '[{"pdf_file":"Kelas 000-009.pdf","pdf_page":14,"raw_title":"005.101 Philosophy and Theory of Computer Programming/Filsafat dan Teori Pemrograman Komputer"}]'::jsonb,
            14,
            'Sytems (Sistem)'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '005.102'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '005.102',
            'Aneka Ragam Pemrograman Komputer',
            'Miscellany of Computer Programming',
            '005.102 Miscellany of Computer Programming/Aneka Ragam Pemrograman Komputer',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '005.1' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sytems (Sistem)"}]'::jsonb,
            '[{"pdf_file":"Kelas 000-009.pdf","pdf_page":14,"raw_title":"005.102 Miscellany of Computer Programming/Aneka Ragam Pemrograman Komputer"}]'::jsonb,
            14,
            'Sytems (Sistem)'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '005.103'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '005.103',
            'Kamus Pemrograman Komputer, Ensiklopedia Pemrograman',
            'Dictionaries, Encyclopedias, Concordances of Computer Programming',
            '005.103 Dictionaries, Encyclopedias, Concordances of Computer Programming/Kamus Pemrograman Komputer, Ensiklopedia Pemrograman',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '005.1' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sytems (Sistem)"},{"type":"note","text":"Komputer, Konkordans Pemrograman Komputer"}]'::jsonb,
            '[{"pdf_file":"Kelas 000-009.pdf","pdf_page":14,"raw_title":"005.103 Dictionaries, Encyclopedias, Concordances of Computer Programming/Kamus Pemrograman Komputer, Ensiklopedia Pemrograman"}]'::jsonb,
            14,
            'Sytems (Sistem)
Komputer, Konkordans Pemrograman Komputer'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '005.105'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '005.105',
            'Terbitan Berseri Pemrograman Komputer, Terbitan Berkala Pemrograman Komputer',
            'Serial Publications of Computer Programming',
            '005.105 Serial Publications of Computer Programming/Terbitan Berseri Pemrograman Komputer, Terbitan Berkala Pemrograman Komputer',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '005.1' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sytems (Sistem)"},{"type":"scope_note","text":"Kelaskan di sini majalah pemrograman komputer, jurnal pemrograman komputer, buletin pemrograman komputer"}]'::jsonb,
            '[{"pdf_file":"Kelas 000-009.pdf","pdf_page":14,"raw_title":"005.105 Serial Publications of Computer Programming/Terbitan Berseri Pemrograman Komputer, Terbitan Berkala Pemrograman Komputer"}]'::jsonb,
            14,
            'Sytems (Sistem)
Kelaskan di sini majalah pemrograman komputer, jurnal pemrograman komputer, buletin pemrograman komputer'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '005.107'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '005.107',
            'Pendidikan Pemrograman Komputer, Pelatihan Pemrograman Komputer',
            'Computer Programming Education',
            '005.107 Computer Programming Education/Pendidikan Pemrograman Komputer, Pelatihan Pemrograman Komputer',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '005.1' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sytems (Sistem)"}]'::jsonb,
            '[{"pdf_file":"Kelas 000-009.pdf","pdf_page":14,"raw_title":"005.107 Computer Programming Education/Pendidikan Pemrograman Komputer, Pelatihan Pemrograman Komputer"}]'::jsonb,
            14,
            'Sytems (Sistem)'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '005.109'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '005.109',
            'Sejarah Pemrograman Komputer, Lokasi Geografis Tertentu Pemrograman',
            'History and Geographic Treatment of Computer Programming',
            '005.109 History and Geographic Treatment of Computer Programming/Sejarah Pemrograman Komputer, Lokasi Geografis Tertentu Pemrograman',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '005.1' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sytems (Sistem)"},{"type":"note","text":"Komputer"}]'::jsonb,
            '[{"pdf_file":"Kelas 000-009.pdf","pdf_page":14,"raw_title":"005.109 History and Geographic Treatment of Computer Programming/Sejarah Pemrograman Komputer, Lokasi Geografis Tertentu Pemrograman"}]'::jsonb,
            14,
            'Sytems (Sistem)
Komputer'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '005.112'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '005.112',
            'Pemrograman Modular',
            'Modular Programming',
            '005.112 Modular Programming/Pemrograman Modular',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '005.11' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sytems (Sistem)"}]'::jsonb,
            '[{"pdf_file":"Kelas 000-009.pdf","pdf_page":15,"raw_title":"005.112 Modular Programming/Pemrograman Modular"}]'::jsonb,
            15,
            'Sytems (Sistem)'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '005.113'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '005.113',
            'Pemrograman Terstruktur',
            'Structured Programming',
            '005.113 Structured Programming/Pemrograman Terstruktur',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '005.11' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sytems (Sistem)"}]'::jsonb,
            '[{"pdf_file":"Kelas 000-009.pdf","pdf_page":15,"raw_title":"005.113 Structured Programming/Pemrograman Terstruktur"}]'::jsonb,
            15,
            'Sytems (Sistem)'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '005.114'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '005.114',
            'Pemrograman Fungsional',
            'Functional Programming',
            '005.114 Functional Programming/Pemrograman Fungsional',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '005.11' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sytems (Sistem)"}]'::jsonb,
            '[{"pdf_file":"Kelas 000-009.pdf","pdf_page":15,"raw_title":"005.114 Functional Programming/Pemrograman Fungsional"}]'::jsonb,
            15,
            'Sytems (Sistem)'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '005.116'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '005.116',
            'Pemrograman Terbatas',
            'Constraint Programming',
            '005.116 Constraint Programming/Pemrograman Terbatas',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '005.11' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sytems (Sistem)"}]'::jsonb,
            '[{"pdf_file":"Kelas 000-009.pdf","pdf_page":15,"raw_title":"005.116 Constraint Programming/Pemrograman Terbatas"}]'::jsonb,
            15,
            'Sytems (Sistem)'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '005.117'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '005.117',
            'Pemrograman Berbasis Objek',
            'Object Oriented Programming, OOP',
            '005.117 Object Oriented Programming, OOP/Pemrograman Berbasis Objek',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '005.11' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sytems (Sistem)"}]'::jsonb,
            '[{"pdf_file":"Kelas 000-009.pdf","pdf_page":15,"raw_title":"005.117 Object Oriented Programming, OOP/Pemrograman Berbasis Objek"}]'::jsonb,
            15,
            'Sytems (Sistem)'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '005.118'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '005.118',
            'Pemrograman Visual',
            'Visual Programming',
            '005.118 Visual Programming/Pemrograman Visual',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '005.11' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sytems (Sistem)"},{"type":"example","text":"Contoh: Pascal, Delphi, Visual Basic, Fox Pro, Visual Studio, dan lain-lain"},{"type":"exclusion_note","text":"Jangan gunakan untuk BASIC; kelaskan di nomor 005.362"}]'::jsonb,
            '[{"pdf_file":"Kelas 000-009.pdf","pdf_page":15,"raw_title":"005.118 Visual Programming/Pemrograman Visual"}]'::jsonb,
            15,
            'Sytems (Sistem)
Contoh: Pascal, Delphi, Visual Basic, Fox Pro, Visual Studio, dan lain-lain
Jangan gunakan untuk BASIC; kelaskan di nomor 005.362'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '005.131'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '005.131',
            'Logika Matematika Pemrograman',
            'Mathematical Logic Programming',
            '005.131 Mathematical Logic Programming/Logika Matematika Pemrograman',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '005.13' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sytems (Sistem)"},{"type":"scope_note","text":"Kelaskan di sini automata/otomata"},{"type":"see_also","text":"Lihat juga 511.3 untuk logika matematika ditinjau dari matematika"}]'::jsonb,
            '[{"pdf_file":"Kelas 000-009.pdf","pdf_page":16,"raw_title":"005.131 Mathematical Logic Programming/Logika Matematika Pemrograman"}]'::jsonb,
            16,
            'Sytems (Sistem)
Kelaskan di sini automata/otomata
Lihat juga 511.3 untuk logika matematika ditinjau dari matematika'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '005.133'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '005.133',
            'Bahasa Pemrograman Khusus',
            'Specific Programming Language',
            '005.133 Specific Programming Language/Bahasa Pemrograman Khusus',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '005.13' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sytems (Sistem)"},{"type":"scope_note","text":"Kelaskan di sini C++"}]'::jsonb,
            '[{"pdf_file":"Kelas 000-009.pdf","pdf_page":16,"raw_title":"005.133 Specific Programming Language/Bahasa Pemrograman Khusus"}]'::jsonb,
            16,
            'Sytems (Sistem)
Kelaskan di sini C++'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '005.136'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '005.136',
            'Bahasa Mesin, Bahasa Assembly',
            'Machine and Assembly Language',
            '005.136 Machine and Assembly Language/Bahasa Mesin, Bahasa Assembly',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '005.13' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sytems (Sistem)"},{"type":"exclusion_note","text":"Jangan gunakan untuk assembler; kelaskan di nomor 005.456"}]'::jsonb,
            '[{"pdf_file":"Kelas 000-009.pdf","pdf_page":16,"raw_title":"005.136 Machine and Assembly Language/Bahasa Mesin, Bahasa Assembly"}]'::jsonb,
            16,
            'Sytems (Sistem)
Jangan gunakan untuk assembler; kelaskan di nomor 005.456'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '005.262'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '005.262',
            'Pemrograman untuk Bahasa Pemrograman Tertentu',
            'Programming in Specific Program Language',
            '005.262 Programming in Specific Program Language/Pemrograman untuk Bahasa Pemrograman Tertentu',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '005.26' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sytems (Sistem)"}]'::jsonb,
            '[{"pdf_file":"Kelas 000-009.pdf","pdf_page":17,"raw_title":"005.262 Programming in Specific Program Language/Pemrograman untuk Bahasa Pemrograman Tertentu"}]'::jsonb,
            17,
            'Sytems (Sistem)'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '005.265'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '005.265',
            'Pemrograman untuk Komputer Tertentu',
            'Programming for Specific Computers',
            '005.265 Programming for Specific Computers/Pemrograman untuk Komputer Tertentu',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '005.26' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sytems (Sistem)"},{"type":"scope_note","text":"Kelaskan di sini pemrograman untuk Apple Mac"},{"type":"exclusion_note","text":"Jangan gunakan untuk Apple Mac sebagai sistem operasi komputer; kelaskan di nomor 005.432"}]'::jsonb,
            '[{"pdf_file":"Kelas 000-009.pdf","pdf_page":17,"raw_title":"005.265 Programming for Specific Computers/Pemrograman untuk Komputer Tertentu"}]'::jsonb,
            17,
            'Sytems (Sistem)
Kelaskan di sini pemrograman untuk Apple Mac
Jangan gunakan untuk Apple Mac sebagai sistem operasi komputer; kelaskan di nomor 005.432'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '005.268'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '005.268',
            'Pemrograman untuk Sistem Operasi Tertentu',
            'Programming for Specific Operating Systems',
            '005.268 Programming for Specific Operating Systems/Pemrograman untuk Sistem Operasi Tertentu',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '005.26' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sytems (Sistem)"},{"type":"scope_note","text":"Kelaskan di sini pemrograman untuk Linux, pemrograman untuk Microsoft Windows"},{"type":"exclusion_note","text":"Jangan gunakan untuk Linux sebagai sistem operasi komputer; kelaskan di nomor 005.432"},{"type":"exclusion_note","text":"Jangan gunakan untuk Microsoft Windows sebagai sistem operasi komputer; kelaskan di nomor 005.432"}]'::jsonb,
            '[{"pdf_file":"Kelas 000-009.pdf","pdf_page":18,"raw_title":"005.268 Programming for Specific Operating Systems/Pemrograman untuk Sistem Operasi Tertentu"}]'::jsonb,
            18,
            'Sytems (Sistem)
Kelaskan di sini pemrograman untuk Linux, pemrograman untuk Microsoft Windows
Jangan gunakan untuk Linux sebagai sistem operasi komputer; kelaskan di nomor 005.432
Jangan gunakan untuk Microsoft Windows sebagai sistem operasi komputer; kelaskan di nomor 005.432'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '005.269'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '005.269',
            'Pemrograman untuk Pengguna Antarmuka Tertentu',
            'Programming for Specific User Interfaces',
            '005.269 Programming for Specific User Interfaces/Pemrograman untuk Pengguna Antarmuka Tertentu',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '005.26' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sytems (Sistem)"},{"type":"example","text":"Contoh: Google Voice Search, gesture recognition, dan lain-lain"}]'::jsonb,
            '[{"pdf_file":"Kelas 000-009.pdf","pdf_page":18,"raw_title":"005.269 Programming for Specific User Interfaces/Pemrograman untuk Pengguna Antarmuka Tertentu"}]'::jsonb,
            18,
            'Sytems (Sistem)
Contoh: Google Voice Search, gesture recognition, dan lain-lain'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '005.273'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '005.273',
            'Pemrograman untuk Sistem Komputer Real Time, Pemrograman untuk Sistem Komputer',
            'Programming for Real Time Computer Systems',
            '005.273 Programming for Real Time Computer Systems/Pemrograman untuk Sistem Komputer Real Time, Pemrograman untuk Sistem Komputer',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '005.27' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sytems (Sistem)"},{"type":"note","text":"Waktu Sebenarnya"}]'::jsonb,
            '[{"pdf_file":"Kelas 000-009.pdf","pdf_page":18,"raw_title":"005.273 Programming for Real Time Computer Systems/Pemrograman untuk Sistem Komputer Real Time, Pemrograman untuk Sistem Komputer"}]'::jsonb,
            18,
            'Sytems (Sistem)
Waktu Sebenarnya'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '005.275'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '005.275',
            'Pemrograman untuk Komputer Multiprosessor',
            'Programming for Multiprocessor Computers',
            '005.275 Programming for Multiprocessor Computers/Pemrograman untuk Komputer Multiprosessor',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '005.27' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sytems (Sistem)"},{"type":"scope_note","text":"Kelaskan di sini concurrent, paraller programming"}]'::jsonb,
            '[{"pdf_file":"Kelas 000-009.pdf","pdf_page":18,"raw_title":"005.275 Programming for Multiprocessor Computers/Pemrograman untuk Komputer Multiprosessor"}]'::jsonb,
            18,
            'Sytems (Sistem)
Kelaskan di sini concurrent, paraller programming'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '005.276'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '005.276',
            'Pemrograman untuk Komputer Terdistribusi',
            'Programming for Distributed Computing',
            '005.276 Programming for Distributed Computing/Pemrograman untuk Komputer Terdistribusi',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '005.27' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sytems (Sistem)"},{"type":"scope_note","text":"Kelaskan di sini pemrograman untuk Unix"}]'::jsonb,
            '[{"pdf_file":"Kelas 000-009.pdf","pdf_page":18,"raw_title":"005.276 Programming for Distributed Computing/Pemrograman untuk Komputer Terdistribusi"}]'::jsonb,
            18,
            'Sytems (Sistem)
Kelaskan di sini pemrograman untuk Unix'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '005.362'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '005.362',
            'Perangkat Lunak dalam Bahasa Pemrograman Tertentu',
            'Software in Specific Programming Language',
            '005.362 Software in Specific Programming Language/Perangkat Lunak dalam Bahasa Pemrograman Tertentu',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '005.36' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sytems (Sistem)"},{"type":"scope_note","text":"Kelaskan di sini BASIC"}]'::jsonb,
            '[{"pdf_file":"Kelas 000-009.pdf","pdf_page":19,"raw_title":"005.362 Software in Specific Programming Language/Perangkat Lunak dalam Bahasa Pemrograman Tertentu"}]'::jsonb,
            19,
            'Sytems (Sistem)
Kelaskan di sini BASIC'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '005.365'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '005.365',
            'Perangkat Lunak untuk Komputer Tertentu',
            'Software for Specific Computers',
            '005.365 Software for Specific Computers/Perangkat Lunak untuk Komputer Tertentu',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '005.36' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sytems (Sistem)"},{"type":"scope_note","text":"Kelaskan di sini perangkat lunak untuk Apple iMac"},{"type":"example","text":"Contoh: software Itunes"},{"type":"exclusion_note","text":"Jangan gunakan untuk Apple iMac sebagai sistem operasi komputer; kelaskan di nomor 005.432"}]'::jsonb,
            '[{"pdf_file":"Kelas 000-009.pdf","pdf_page":19,"raw_title":"005.365 Software for Specific Computers/Perangkat Lunak untuk Komputer Tertentu"}]'::jsonb,
            19,
            'Sytems (Sistem)
Kelaskan di sini perangkat lunak untuk Apple iMac
Contoh: software Itunes
Jangan gunakan untuk Apple iMac sebagai sistem operasi komputer; kelaskan di nomor 005.432'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '005.432'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '005.432',
            'Sistem Operasi Tertentu',
            'Specific Operating System',
            '005.432 Specific Operating System/Sistem Operasi Tertentu',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '005.43' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sytems (Sistem)"},{"type":"scope_note","text":"Kelaskan di sini sistem operasi Microsoft Windows, Linux, Unix, Apple Mac OS, MS-DOS, Android, dan lain-lain"},{"type":"example","text":"Contoh: Windows XP, Windows 7, Windows 8, Linux Ubuntu, Linux Mandriva, Linux Suse, dan lain-lain"}]'::jsonb,
            '[{"pdf_file":"Kelas 000-009.pdf","pdf_page":20,"raw_title":"005.432 Specific Operating System/Sistem Operasi Tertentu"}]'::jsonb,
            20,
            'Sytems (Sistem)
Kelaskan di sini sistem operasi Microsoft Windows, Linux, Unix, Apple Mac OS, MS-DOS, Android, dan lain-lain
Contoh: Windows XP, Windows 7, Windows 8, Linux Ubuntu, Linux Mandriva, Linux Suse, dan lain-lain'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '005.437'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '005.437',
            'Tampilan Antarmuka Sistem Operasi',
            'User Interface Operating System',
            '005.437 User Interface Operating System/Tampilan Antarmuka Sistem Operasi',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '005.43' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sytems (Sistem)"}]'::jsonb,
            '[{"pdf_file":"Kelas 000-009.pdf","pdf_page":20,"raw_title":"005.437 User Interface Operating System/Tampilan Antarmuka Sistem Operasi"}]'::jsonb,
            20,
            'Sytems (Sistem)'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '005.452'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '005.452',
            'Interpreter',
            'Interpreters',
            '005.452 Interpreters/Interpreter',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '005.45' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sytems (Sistem)"}]'::jsonb,
            '[{"pdf_file":"Kelas 000-009.pdf","pdf_page":20,"raw_title":"005.452 Interpreters/Interpreter"}]'::jsonb,
            20,
            'Sytems (Sistem)'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '005.453'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '005.453',
            'Kompiler',
            'Compilers',
            '005.453 Compilers/Kompiler',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '005.45' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sytems (Sistem)"}]'::jsonb,
            '[{"pdf_file":"Kelas 000-009.pdf","pdf_page":20,"raw_title":"005.453 Compilers/Kompiler"}]'::jsonb,
            20,
            'Sytems (Sistem)'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '005.454'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '005.454',
            'Assembler',
            'Assembler',
            '005.454 Assembler/Assembler',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '005.45' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sytems (Sistem)"}]'::jsonb,
            '[{"pdf_file":"Kelas 000-009.pdf","pdf_page":20,"raw_title":"005.454 Assembler/Assembler"}]'::jsonb,
            20,
            'Sytems (Sistem)'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '005.741'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '005.741',
            'Pengorganisasian File, Metode Pengaksesan File',
            'File Organizations and Acces Methods',
            '005.741 File Organizations and Acces Methods/Pengorganisasian File, Metode Pengaksesan File',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '005.74' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sytems (Sistem)"},{"type":"scope_note","text":"Kelaskan di sini hashing, indexing, sorting"}]'::jsonb,
            '[{"pdf_file":"Kelas 000-009.pdf","pdf_page":22,"raw_title":"005.741 File Organizations and Acces Methods/Pengorganisasian File, Metode Pengaksesan File"}]'::jsonb,
            22,
            'Sytems (Sistem)
Kelaskan di sini hashing, indexing, sorting'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '005.743'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '005.743',
            'Desain Database, Arsitektur Database',
            'Database Design, Database Architecture',
            '005.743 Database Design, Database Architecture/Desain Database, Arsitektur Database',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '005.74' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sytems (Sistem)"},{"type":"scope_note","text":"Kelaskan di sini data model"}]'::jsonb,
            '[{"pdf_file":"Kelas 000-009.pdf","pdf_page":22,"raw_title":"005.743 Database Design, Database Architecture/Desain Database, Arsitektur Database"}]'::jsonb,
            22,
            'Sytems (Sistem)
Kelaskan di sini data model'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '005.746'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '005.746',
            'Kompresi Data, Kompresi File',
            'Data Compression, File Compression',
            '005.746 Data Compression, File Compression/Kompresi Data, Kompresi File',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '005.74' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sytems (Sistem)"},{"type":"example","text":"Contoh: Winzip, Winrar, 7zip, dan lain-lain"}]'::jsonb,
            '[{"pdf_file":"Kelas 000-009.pdf","pdf_page":22,"raw_title":"005.746 Data Compression, File Compression/Kompresi Data, Kompresi File"}]'::jsonb,
            22,
            'Sytems (Sistem)
Contoh: Winzip, Winrar, 7zip, dan lain-lain'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '005.754'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '005.754',
            'Database Jaringan',
            'Network Database',
            '005.754 Network Database/Database Jaringan',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '005.75' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sytems (Sistem)"}]'::jsonb,
            '[{"pdf_file":"Kelas 000-009.pdf","pdf_page":22,"raw_title":"005.754 Network Database/Database Jaringan"}]'::jsonb,
            22,
            'Sytems (Sistem)'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '005.755'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '005.755',
            'Database Hierarkis',
            'Hierarchical Database',
            '005.755 Hierarchical Database/Database Hierarkis',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '005.75' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sytems (Sistem)"}]'::jsonb,
            '[{"pdf_file":"Kelas 000-009.pdf","pdf_page":23,"raw_title":"005.755 Hierarchical Database/Database Hierarkis"}]'::jsonb,
            23,
            'Sytems (Sistem)'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '005.756'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '005.756',
            'Database Relasional, Hubungan Antardatabase',
            'Relational Database',
            '005.756 Relational Database/Database Relasional, Hubungan Antardatabase',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '005.75' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sytems (Sistem)"}]'::jsonb,
            '[{"pdf_file":"Kelas 000-009.pdf","pdf_page":23,"raw_title":"005.756 Relational Database/Database Relasional, Hubungan Antardatabase"}]'::jsonb,
            23,
            'Sytems (Sistem)'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '005.759'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '005.759',
            'Manajemen Sistem Database Teks Lengkap',
            'Full Text Database Management Systems',
            '005.759 Full Text Database Management Systems/Manajemen Sistem Database Teks Lengkap',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '005.75' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sytems (Sistem)"}]'::jsonb,
            '[{"pdf_file":"Kelas 000-009.pdf","pdf_page":23,"raw_title":"005.759 Full Text Database Management Systems/Manajemen Sistem Database Teks Lengkap"}]'::jsonb,
            23,
            'Sytems (Sistem)'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '005.824'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '005.824',
            'Data Enkripsi',
            'Data Encryption',
            '005.824 Data Encryption/Data Enkripsi',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '005.82' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sytems (Sistem)"},{"type":"scope_note","text":"Kelaskan di sini ciphers, digital cryptography/kriptografi digital, sandi digital"},{"type":"inclusion_note","text":"Termasuk electronic signatures/tanda tangan elektronik, digital signatures/tanda tangan digital"},{"type":"see_also","text":"Lihat juga 358.24 untuk kriptografi militer"},{"type":"see_also","text":"Lihat juga 652.8 untuk karya komprehensif tentang kriptografi"}]'::jsonb,
            '[{"pdf_file":"Kelas 000-009.pdf","pdf_page":23,"raw_title":"005.824 Data Encryption/Data Enkripsi"}]'::jsonb,
            23,
            'Sytems (Sistem)
Kelaskan di sini ciphers, digital cryptography/kriptografi digital, sandi digital
Termasuk electronic signatures/tanda tangan elektronik, digital signatures/tanda tangan digital
Lihat juga 358.24 untuk kriptografi militer
Lihat juga 652.8 untuk karya komprehensif tentang kriptografi'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '006.242'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '006.242',
            'Kode Bar, Barkod',
            'Bar Coding, Barcode',
            '006.242 Bar Coding, Barcode/Kode Bar, Barkod',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '006.24' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sytems (Sistem)"},{"type":"scope_note","text":"Kelaskan di sini QR code/quick response code"}]'::jsonb,
            '[{"pdf_file":"Kelas 000-009.pdf","pdf_page":24,"raw_title":"006.242 Bar Coding, Barcode/Kode Bar, Barkod"}]'::jsonb,
            24,
            'Sytems (Sistem)
Kelaskan di sini QR code/quick response code'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '006.245'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '006.245',
            'Identifikasi Radio Frekuensi',
            'Radio Frequency Identification, RFID',
            '006.245 Radio Frequency Identification, RFID/Identifikasi Radio Frekuensi',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '006.24' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sytems (Sistem)"}]'::jsonb,
            '[{"pdf_file":"Kelas 000-009.pdf","pdf_page":24,"raw_title":"006.245 Radio Frequency Identification, RFID/Identifikasi Radio Frekuensi"}]'::jsonb,
            24,
            'Sytems (Sistem)'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '006.686'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '006.686',
            'Corel Draw',
            'CorelDRAW',
            '006.686 CorelDRAW/Corel Draw',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '006.6' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sytems (Sistem)"}]'::jsonb,
            '[{"pdf_file":"Kelas 000-009.pdf","pdf_page":26,"raw_title":"006.686 CorelDRAW/Corel Draw"}]'::jsonb,
            26,
            'Sytems (Sistem)'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '006.693'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '006.693',
            'Komputer Grafis Tiga Dimensi',
            'Three Dimensional Graphics, 3-D',
            '006.693 Three Dimensional Graphics, 3-D/Komputer Grafis Tiga Dimensi',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '006.6' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sytems (Sistem)"}]'::jsonb,
            '[{"pdf_file":"Kelas 000-009.pdf","pdf_page":26,"raw_title":"006.693 Three Dimensional Graphics, 3-D/Komputer Grafis Tiga Dimensi"}]'::jsonb,
            26,
            'Sytems (Sistem)'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '006.696'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '006.696',
            'Video Digital, Animasi Komputer',
            'Digital Video, Computer Animation',
            '006.696 Digital Video, Computer Animation/Video Digital, Animasi Komputer',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '006.6' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sytems (Sistem)"},{"type":"see_also","text":"Lihat juga 776.6 untuk animasi dan video dalam seni komputer"}]'::jsonb,
            '[{"pdf_file":"Kelas 000-009.pdf","pdf_page":26,"raw_title":"006.696 Digital Video, Computer Animation/Video Digital, Animasi Komputer"}]'::jsonb,
            26,
            'Sytems (Sistem)
Lihat juga 776.6 untuk animasi dan video dalam seni komputer'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '006.752'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '006.752',
            'Blog, Web Blog',
            'Blogs',
            '006.752 Blogs/Blog, Web Blog',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '006.75' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sytems (Sistem)"}]'::jsonb,
            '[{"pdf_file":"Kelas 000-009.pdf","pdf_page":26,"raw_title":"006.752 Blogs/Blog, Web Blog"}]'::jsonb,
            26,
            'Sytems (Sistem)'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '006.753'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '006.753',
            'Wiki',
            'Wikis',
            '006.753 Wikis/Wiki',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '006.75' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sytems (Sistem)"},{"type":"inclusion_note","text":"Termasuk Wikipedia, Wikileaks"}]'::jsonb,
            '[{"pdf_file":"Kelas 000-009.pdf","pdf_page":27,"raw_title":"006.753 Wikis/Wiki"}]'::jsonb,
            27,
            'Sytems (Sistem)
Termasuk Wikipedia, Wikileaks'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '006.754'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '006.754',
            'Situs Jejaring Sosial, Sosial Media, Sosmed, Media Sosial, Medsos',
            'Online Social Network',
            '006.754 Online Social Network/Situs Jejaring Sosial, Sosial Media, Sosmed, Media Sosial, Medsos',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '006.75' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sytems (Sistem)"},{"type":"scope_note","text":"Kelaskan di sini Facebook, Twitter, Friendster, Myspace, Plurk, Whatsapp/WA, Line, Instagram, Path, Kakao Talk, Wechat, BBM/Blackberry"},{"type":"note","text":"Messenger, Linkedin, Pinterest, MIChat, Google+/Google Plus, YouTube, dan lain-lain"},{"type":"see_also","text":"Lihat juga 004.678 untuk mesin pencari Google"},{"type":"see_also","text":"Lihat juga 381.142 untuk karya komprehensif tentang bisnis online"}]'::jsonb,
            '[{"pdf_file":"Kelas 000-009.pdf","pdf_page":27,"raw_title":"006.754 Online Social Network/Situs Jejaring Sosial, Sosial Media, Sosmed, Media Sosial, Medsos"}]'::jsonb,
            27,
            'Sytems (Sistem)
Kelaskan di sini Facebook, Twitter, Friendster, Myspace, Plurk, Whatsapp/WA, Line, Instagram, Path, Kakao Talk, Wechat, BBM/Blackberry
Messenger, Linkedin, Pinterest, MIChat, Google+/Google Plus, YouTube, dan lain-lain
Lihat juga 004.678 untuk mesin pencari Google
Lihat juga 381.142 untuk karya komprehensif tentang bisnis online'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '015.598'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '015.598',
            'Bibliografi Karya dari Indonesia, Katalog Karya dari Indonesia',
            NULL,
            '015.598 Bibliografi Karya dari Indonesia, Katalog Karya dari Indonesia',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '015' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"note","text":"Tambahkan pada nomor dasar 015.notasi dari Tabel 2 Perluasan Wilayah Indonesia untuk lokasi yang lebih rinci."},{"type":"example","text":"Contoh: bibliografi di Surabaya 015.5982861, katalog penerbit di Solo 015.5982691."}]'::jsonb,
            '[{"pdf_file":"Kelas 010-019.pdf","pdf_page":4,"raw_title":"015.598 Bibliografi Karya dari Indonesia, Katalog Karya dari Indonesia"}]'::jsonb,
            4,
            'Tambahkan pada nomor dasar 015.notasi dari Tabel 2 Perluasan Wilayah Indonesia untuk lokasi yang lebih rinci.
Contoh: bibliografi di Surabaya 015.5982861, katalog penerbit di Solo 015.5982691.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '020.621'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '020.621',
            'Organisasi Internasional Perpustakaan dan Informasi',
            NULL,
            '020.621 Organisasi Internasional Perpustakaan dan Informasi',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '020.62' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"note","text":"Organisasi internasional arsip dan kearsipan masuk ke kelas ini."},{"type":"example","text":"Contoh: Federasi Internasional Asosiasi dan Institusi Perpustakaan/IFLA."}]'::jsonb,
            '[{"pdf_file":"Kelas 020-029.pdf","pdf_page":2,"raw_title":"020.621 Organisasi Internasional Perpustakaan dan Informasi"}]'::jsonb,
            2,
            'Organisasi internasional arsip dan kearsipan masuk ke kelas ini.
Contoh: Federasi Internasional Asosiasi dan Institusi Perpustakaan/IFLA.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '020.622'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '020.622',
            'Organisasi Nasional Perpustakaan',
            NULL,
            '020.622 Organisasi Nasional Perpustakaan',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '020.62' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"note","text":"Organisasi nasional arsip dan kearsipan masuk ke kelas ini."},{"type":"note","text":"Tambahkan pada nomor dasar 020.622 notasi 3 - 9 dari Tabel 2 ."},{"type":"example","text":"Contoh: asosiasi perpustakaan di India 020.62254."}]'::jsonb,
            '[{"pdf_file":"Kelas 020-029.pdf","pdf_page":2,"raw_title":"020.622 Organisasi Nasional Perpustakaan"}]'::jsonb,
            2,
            'Organisasi nasional arsip dan kearsipan masuk ke kelas ini.
Tambahkan pada nomor dasar 020.622 notasi 3 - 9 dari Tabel 2 .
Contoh: asosiasi perpustakaan di India 020.62254.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '021.642'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '021.642',
            'Katalog Bersama',
            NULL,
            '021.642 Katalog Bersama',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '021.64' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[]'::jsonb,
            '[{"pdf_file":"Kelas 020-029.pdf","pdf_page":3,"raw_title":"021.642 Katalog Bersama"}]'::jsonb,
            3,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '025.042'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '025.042',
            'Perpustakaan Digital',
            NULL,
            '025.042 Perpustakaan Digital',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '025.04' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manajemen Personalia Perpustakaan"},{"type":"note","text":"Sistem informasi internet sebagai penyimpanan dan temu kembali masuk ke kelas ini."},{"type":"note","text":"Begitu juga literasi internet, repositori digital, sumber daya elektronik."}]'::jsonb,
            '[{"pdf_file":"Kelas 020-029.pdf","pdf_page":6,"raw_title":"025.042 Perpustakaan Digital"}]'::jsonb,
            6,
            'Manajemen Personalia Perpustakaan
Sistem informasi internet sebagai penyimpanan dan temu kembali masuk ke kelas ini.
Begitu juga literasi internet, repositori digital, sumber daya elektronik.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '025.213'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '025.213',
            'Sensor Koleksi',
            NULL,
            '025.213 Sensor Koleksi',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '025.21' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manajemen Personalia Perpustakaan"}]'::jsonb,
            '[{"pdf_file":"Kelas 020-029.pdf","pdf_page":7,"raw_title":"025.213 Sensor Koleksi"}]'::jsonb,
            7,
            'Manajemen Personalia Perpustakaan'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '025.216'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '025.216',
            'Penyiangan Koleksi',
            NULL,
            '025.216 Penyiangan Koleksi',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '025.21' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manajemen Personalia Perpustakaan"}]'::jsonb,
            '[{"pdf_file":"Kelas 020-029.pdf","pdf_page":7,"raw_title":"025.216 Penyiangan Koleksi"}]'::jsonb,
            7,
            'Manajemen Personalia Perpustakaan'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '025.316'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '025.316',
            'Format Catatan Terbaca Mesin',
            NULL,
            '025.316 Format Catatan Terbaca Mesin',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '025.31' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manajemen Personalia Perpustakaan"},{"type":"note","text":"Karya komprehensif tentang format katalog masuk ke kelas ini."},{"type":"note","text":"Begitu juga Machine-Readable Cataloging/MARC."}]'::jsonb,
            '[{"pdf_file":"Kelas 020-029.pdf","pdf_page":8,"raw_title":"025.316 Format Catatan Terbaca Mesin"}]'::jsonb,
            8,
            'Manajemen Personalia Perpustakaan
Karya komprehensif tentang format katalog masuk ke kelas ini.
Begitu juga Machine-Readable Cataloging/MARC.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '025.324'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '025.324',
            'Deskripsi Bibliografis',
            NULL,
            '025.324 Deskripsi Bibliografis',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '025.32' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manajemen Personalia Perpustakaan"},{"type":"note","text":"International Standard Bibliographic Description/ISBD masuk ke kelas ini."},{"type":"note","text":"Begitu juga Anglo American Cataloging Rules/AACR/AACR2, Resource Description and Access/RDA, Dublin Core."}]'::jsonb,
            '[{"pdf_file":"Kelas 020-029.pdf","pdf_page":8,"raw_title":"025.324 Deskripsi Bibliografis"}]'::jsonb,
            8,
            'Manajemen Personalia Perpustakaan
International Standard Bibliographic Description/ISBD masuk ke kelas ini.
Begitu juga Anglo American Cataloging Rules/AACR/AACR2, Resource Description and Access/RDA, Dublin Core.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '025.428'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '025.428',
            'Penempatan di Rak',
            NULL,
            '025.428 Penempatan di Rak',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '025.42' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manajemen Personalia Perpustakaan"},{"type":"note","text":"Shelflisting: pendaftaran nomor buku menurut urutan letak."}]'::jsonb,
            '[{"pdf_file":"Kelas 020-029.pdf","pdf_page":9,"raw_title":"025.428 Penempatan di Rak"}]'::jsonb,
            9,
            'Manajemen Personalia Perpustakaan
Shelflisting: pendaftaran nomor buku menurut urutan letak.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '025.431'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '025.431',
            'Klasifikasi Persepuluhan Dewey',
            NULL,
            '025.431 Klasifikasi Persepuluhan Dewey',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '025.43' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manajemen Personalia Perpustakaan"}]'::jsonb,
            '[{"pdf_file":"Kelas 020-029.pdf","pdf_page":9,"raw_title":"025.431 Klasifikasi Persepuluhan Dewey"}]'::jsonb,
            9,
            'Manajemen Personalia Perpustakaan'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '025.432'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '025.432',
            'Klasifikasi Persepuluhan Universal',
            NULL,
            '025.432 Klasifikasi Persepuluhan Universal',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '025.43' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manajemen Personalia Perpustakaan"}]'::jsonb,
            '[{"pdf_file":"Kelas 020-029.pdf","pdf_page":9,"raw_title":"025.432 Klasifikasi Persepuluhan Universal"}]'::jsonb,
            9,
            'Manajemen Personalia Perpustakaan'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '025.433'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '025.433',
            'Klasifikasi Library of Congress',
            NULL,
            '025.433 Klasifikasi Library of Congress',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '025.43' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manajemen Personalia Perpustakaan"}]'::jsonb,
            '[{"pdf_file":"Kelas 020-029.pdf","pdf_page":9,"raw_title":"025.433 Klasifikasi Library of Congress"}]'::jsonb,
            9,
            'Manajemen Personalia Perpustakaan'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '025.434'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '025.434',
            'Klasifikasi Bibliografi Bliss',
            NULL,
            '025.434 Klasifikasi Bibliografi Bliss',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '025.43' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manajemen Personalia Perpustakaan"}]'::jsonb,
            '[{"pdf_file":"Kelas 020-029.pdf","pdf_page":9,"raw_title":"025.434 Klasifikasi Bibliografi Bliss"}]'::jsonb,
            9,
            'Manajemen Personalia Perpustakaan'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '025.435'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '025.435',
            'Klasifikasi Colon',
            NULL,
            '025.435 Klasifikasi Colon',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '025.43' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manajemen Personalia Perpustakaan"}]'::jsonb,
            '[{"pdf_file":"Kelas 020-029.pdf","pdf_page":9,"raw_title":"025.435 Klasifikasi Colon"}]'::jsonb,
            9,
            'Manajemen Personalia Perpustakaan'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '025.486'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '025.486',
            'Pengindeksan Teks Penuh',
            NULL,
            '025.486 Pengindeksan Teks Penuh',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '025.4' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manajemen Personalia Perpustakaan"},{"type":"note","text":"Pengindeksan kata kunci masuk ke kelas ini."}]'::jsonb,
            '[{"pdf_file":"Kelas 020-029.pdf","pdf_page":10,"raw_title":"025.486 Pengindeksan Teks Penuh"}]'::jsonb,
            10,
            'Manajemen Personalia Perpustakaan
Pengindeksan kata kunci masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '028.487'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '028.487',
            'Penandaan',
            NULL,
            '028.487 Penandaan',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '028' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manajemen Personalia Perpustakaan"}]'::jsonb,
            '[{"pdf_file":"Kelas 020-029.pdf","pdf_page":10,"raw_title":"028.487 Penandaan"}]'::jsonb,
            10,
            'Manajemen Personalia Perpustakaan'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '025.525'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '025.525',
            'Layanan Informasi Terseleksi, Jasa Informasi Terseleksi',
            NULL,
            '025.525 Layanan Informasi Terseleksi, Jasa Informasi Terseleksi',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '025.52' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manajemen Personalia Perpustakaan"},{"type":"note","text":"Layanan kesiagaan informasi/jasa kesiagaan informasi masuk ke kelas ini."}]'::jsonb,
            '[{"pdf_file":"Kelas 020-029.pdf","pdf_page":10,"raw_title":"025.525 Layanan Informasi Terseleksi, Jasa Informasi Terseleksi"}]'::jsonb,
            10,
            'Manajemen Personalia Perpustakaan
Layanan kesiagaan informasi/jasa kesiagaan informasi masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '026.297'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '026.297',
            'Perpustakaan Islam, Kearsipan Islam, Pusat Informasi Islam',
            NULL,
            '026.297 Perpustakaan Islam, Kearsipan Islam, Pusat Informasi Islam',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '026' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manajemen Personalia Perpustakaan"},{"type":"note","text":"Pusat Islam, museum Islam, museum Al-Qur''an masuk ke kelas ini."},{"type":"exclusion_note","text":"Jangan digunakan untuk perpustakaan masjid; kelaskan di 027.67."}]'::jsonb,
            '[{"pdf_file":"Kelas 020-029.pdf","pdf_page":11,"raw_title":"026.297 Perpustakaan Islam, Kearsipan Islam, Pusat Informasi Islam"}]'::jsonb,
            11,
            'Manajemen Personalia Perpustakaan
Pusat Islam, museum Islam, museum Al-Qur''an masuk ke kelas ini.
Jangan digunakan untuk perpustakaan masjid; kelaskan di 027.67.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '027.622'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '027.622',
            'Perpustakaan untuk Orang Dewasa',
            NULL,
            '027.622 Perpustakaan untuk Orang Dewasa',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '027.6' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Perpustakaan Umum, Kearsipan Umum, Pusat Informasi Umum"}]'::jsonb,
            '[{"pdf_file":"Kelas 020-029.pdf","pdf_page":14,"raw_title":"027.622 Perpustakaan untuk Orang Dewasa"}]'::jsonb,
            14,
            'Perpustakaan Umum, Kearsipan Umum, Pusat Informasi Umum'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '027.625'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '027.625',
            'Perpustakaan untuk Anak-anak',
            NULL,
            '027.625 Perpustakaan untuk Anak-anak',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '027.6' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Perpustakaan Umum, Kearsipan Umum, Pusat Informasi Umum"}]'::jsonb,
            '[{"pdf_file":"Kelas 020-029.pdf","pdf_page":14,"raw_title":"027.625 Perpustakaan untuk Anak-anak"}]'::jsonb,
            14,
            'Perpustakaan Umum, Kearsipan Umum, Pusat Informasi Umum'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '027.626'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '027.626',
            'Perpustakaan untuk Remaja dan Kaum Muda',
            NULL,
            '027.626 Perpustakaan untuk Remaja dan Kaum Muda',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '027.6' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Perpustakaan Umum, Kearsipan Umum, Pusat Informasi Umum"}]'::jsonb,
            '[{"pdf_file":"Kelas 020-029.pdf","pdf_page":14,"raw_title":"027.626 Perpustakaan untuk Remaja dan Kaum Muda"}]'::jsonb,
            14,
            'Perpustakaan Umum, Kearsipan Umum, Pusat Informasi Umum'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '027.662'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '027.662',
            'Perpustakaan Rumah Sakit',
            NULL,
            '027.662 Perpustakaan Rumah Sakit',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '027.6' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Perpustakaan Umum, Kearsipan Umum, Pusat Informasi Umum"}]'::jsonb,
            '[{"pdf_file":"Kelas 020-029.pdf","pdf_page":14,"raw_title":"027.662 Perpustakaan Rumah Sakit"}]'::jsonb,
            14,
            'Perpustakaan Umum, Kearsipan Umum, Pusat Informasi Umum'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '027.663'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '027.663',
            'Perpustakaan untuk Penyandang Cacat',
            NULL,
            '027.663 Perpustakaan untuk Penyandang Cacat',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '027.6' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Perpustakaan Umum, Kearsipan Umum, Pusat Informasi Umum"}]'::jsonb,
            '[{"pdf_file":"Kelas 020-029.pdf","pdf_page":14,"raw_title":"027.663 Perpustakaan untuk Penyandang Cacat"}]'::jsonb,
            14,
            'Perpustakaan Umum, Kearsipan Umum, Pusat Informasi Umum'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '027.665'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '027.665',
            'Perpustakaan Penjara, Perpustakaan Lembaga Pemasyarakatan',
            NULL,
            '027.665 Perpustakaan Penjara, Perpustakaan Lembaga Pemasyarakatan',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '027.6' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Perpustakaan Umum, Kearsipan Umum, Pusat Informasi Umum"}]'::jsonb,
            '[{"pdf_file":"Kelas 020-029.pdf","pdf_page":14,"raw_title":"027.665 Perpustakaan Penjara, Perpustakaan Lembaga Pemasyarakatan"}]'::jsonb,
            14,
            'Perpustakaan Umum, Kearsipan Umum, Pusat Informasi Umum'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '028.534'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '028.534',
            'Penggunaan Media Informasi untuk Anak',
            NULL,
            '028.534 Penggunaan Media Informasi untuk Anak',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '028.53' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Perpustakaan Umum, Kearsipan Umum, Pusat Informasi Umum"},{"type":"note","text":"Bacaan anak-anak masuk ke kelas ini."}]'::jsonb,
            '[{"pdf_file":"Kelas 020-029.pdf","pdf_page":16,"raw_title":"028.534 Penggunaan Media Informasi untuk Anak"}]'::jsonb,
            16,
            'Perpustakaan Umum, Kearsipan Umum, Pusat Informasi Umum
Bacaan anak-anak masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '028.535'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '028.535',
            'Penggunaan Media Informasi untuk Remaja',
            NULL,
            '028.535 Penggunaan Media Informasi untuk Remaja',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '028.53' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Perpustakaan Umum, Kearsipan Umum, Pusat Informasi Umum"},{"type":"note","text":"Bacaan remaja masuk ke kelas ini."}]'::jsonb,
            '[{"pdf_file":"Kelas 020-029.pdf","pdf_page":16,"raw_title":"028.535 Penggunaan Media Informasi untuk Remaja"}]'::jsonb,
            16,
            'Perpustakaan Umum, Kearsipan Umum, Pusat Informasi Umum
Bacaan remaja masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '033.931'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '033.931',
            'Ensiklopedia Berbahasa Belanda',
            NULL,
            '033.931 Ensiklopedia Berbahasa Belanda',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '033' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Karya Ensiklopedia Umum"}]'::jsonb,
            '[{"pdf_file":"Kelas 030-039.pdf","pdf_page":2,"raw_title":"033.931 Ensiklopedia Berbahasa Belanda"}]'::jsonb,
            2,
            'Karya Ensiklopedia Umum'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '033.934'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '033.934',
            'Ensiklopedia Berbahasa Plattdeutsch',
            NULL,
            '033.934 Ensiklopedia Berbahasa Plattdeutsch',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '033' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Karya Ensiklopedia Umum"}]'::jsonb,
            '[{"pdf_file":"Kelas 030-039.pdf","pdf_page":2,"raw_title":"033.934 Ensiklopedia Berbahasa Plattdeutsch"}]'::jsonb,
            2,
            'Karya Ensiklopedia Umum'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '033.935'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '033.935',
            'Ensiklopedia Berbahasa Nordik',
            NULL,
            '033.935 Ensiklopedia Berbahasa Nordik',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '033' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Karya Ensiklopedia Umum"},{"type":"note","text":"Ensiklopedia Umum Berbahasa Prancis, Oksitan, Katalan"}]'::jsonb,
            '[{"pdf_file":"Kelas 030-039.pdf","pdf_page":2,"raw_title":"033.935 Ensiklopedia Berbahasa Nordik"}]'::jsonb,
            2,
            'Karya Ensiklopedia Umum
Ensiklopedia Umum Berbahasa Prancis, Oksitan, Katalan'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '035.992'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '035.992',
            'Ensiklopedia Berbahasa Friulia',
            NULL,
            '035.992 Ensiklopedia Berbahasa Friulia',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '035.99' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Karya Ensiklopedia Umum"}]'::jsonb,
            '[{"pdf_file":"Kelas 030-039.pdf","pdf_page":3,"raw_title":"035.992 Ensiklopedia Berbahasa Friulia"}]'::jsonb,
            3,
            'Karya Ensiklopedia Umum'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '035.994'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '035.994',
            'Ensiklopedia Berbahasa Ladin',
            NULL,
            '035.994 Ensiklopedia Berbahasa Ladin',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '035.99' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Karya Ensiklopedia Umum"}]'::jsonb,
            '[{"pdf_file":"Kelas 030-039.pdf","pdf_page":3,"raw_title":"035.994 Ensiklopedia Berbahasa Ladin"}]'::jsonb,
            3,
            'Karya Ensiklopedia Umum'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '035.996'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '035.996',
            'Ensiklopedia Berbahasa Romansch',
            NULL,
            '035.996 Ensiklopedia Berbahasa Romansch',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '035.99' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Karya Ensiklopedia Umum"}]'::jsonb,
            '[{"pdf_file":"Kelas 030-039.pdf","pdf_page":3,"raw_title":"035.996 Ensiklopedia Berbahasa Romansch"}]'::jsonb,
            3,
            'Karya Ensiklopedia Umum'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '037.811'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '037.811',
            'Ensiklopedia Berbahasa Bulgaria',
            NULL,
            '037.811 Ensiklopedia Berbahasa Bulgaria',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '037' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Karya Ensiklopedia Umum"}]'::jsonb,
            '[{"pdf_file":"Kelas 030-039.pdf","pdf_page":4,"raw_title":"037.811 Ensiklopedia Berbahasa Bulgaria"}]'::jsonb,
            4,
            'Karya Ensiklopedia Umum'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '037.819'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '037.819',
            'Ensiklopedia Berbahasa Macedonia',
            NULL,
            '037.819 Ensiklopedia Berbahasa Macedonia',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '037' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Karya Ensiklopedia Umum"}]'::jsonb,
            '[{"pdf_file":"Kelas 030-039.pdf","pdf_page":4,"raw_title":"037.819 Ensiklopedia Berbahasa Macedonia"}]'::jsonb,
            4,
            'Karya Ensiklopedia Umum'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '037.839'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '037.839',
            'Ensiklopedia Berbahasa Bosnia',
            NULL,
            '037.839 Ensiklopedia Berbahasa Bosnia',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '037.83' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Karya Ensiklopedia Umum"}]'::jsonb,
            '[{"pdf_file":"Kelas 030-039.pdf","pdf_page":5,"raw_title":"037.839 Ensiklopedia Berbahasa Bosnia"}]'::jsonb,
            5,
            'Karya Ensiklopedia Umum'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '038.691'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '038.691',
            'Ensiklopedia Berbahasa Islandia',
            NULL,
            '038.691 Ensiklopedia Berbahasa Islandia',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '038' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Karya Ensiklopedia Umum"}]'::jsonb,
            '[{"pdf_file":"Kelas 030-039.pdf","pdf_page":5,"raw_title":"038.691 Ensiklopedia Berbahasa Islandia"}]'::jsonb,
            5,
            'Karya Ensiklopedia Umum'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '038.699'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '038.699',
            'Ensiklopedia Berbahasa Faroe',
            NULL,
            '038.699 Ensiklopedia Berbahasa Faroe',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '038' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Karya Ensiklopedia Umum"}]'::jsonb,
            '[{"pdf_file":"Kelas 030-039.pdf","pdf_page":5,"raw_title":"038.699 Ensiklopedia Berbahasa Faroe"}]'::jsonb,
            5,
            'Karya Ensiklopedia Umum'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '039.995'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '039.995',
            'Ensiklopedia Umum dalam Bahasa-bahasa Papua',
            NULL,
            '039.995 Ensiklopedia Umum dalam Bahasa-bahasa Papua',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '039' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Karya Ensiklopedia Umum"}]'::jsonb,
            '[{"pdf_file":"Kelas 030-039.pdf","pdf_page":7,"raw_title":"039.995 Ensiklopedia Umum dalam Bahasa-bahasa Papua"}]'::jsonb,
            7,
            'Karya Ensiklopedia Umum'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '053.931'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '053.931',
            'Terbitan Berseri Berbahasa Belanda',
            NULL,
            '053.931 Terbitan Berseri Berbahasa Belanda',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '053' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Terbitan Berseri Umum Berbahasa Jerman"}]'::jsonb,
            '[{"pdf_file":"Kelas 050-059.pdf","pdf_page":2,"raw_title":"053.931 Terbitan Berseri Berbahasa Belanda"}]'::jsonb,
            2,
            'Terbitan Berseri Umum Berbahasa Jerman'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '053.934'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '053.934',
            'Terbitan Berseri Berbahasa Plattdeutsch',
            NULL,
            '053.934 Terbitan Berseri Berbahasa Plattdeutsch',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '053' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Terbitan Berseri Umum Berbahasa Jerman"}]'::jsonb,
            '[{"pdf_file":"Kelas 050-059.pdf","pdf_page":3,"raw_title":"053.934 Terbitan Berseri Berbahasa Plattdeutsch"}]'::jsonb,
            3,
            'Terbitan Berseri Umum Berbahasa Jerman'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '053.935'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '053.935',
            'Terbitan Berseri Berbahasa Nordik',
            NULL,
            '053.935 Terbitan Berseri Berbahasa Nordik',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '053' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Terbitan Berseri Umum Berbahasa Jerman"},{"type":"note","text":"Terbitan Berseri Umum Berbahasa Prancis, Oksitan, Katalan"}]'::jsonb,
            '[{"pdf_file":"Kelas 050-059.pdf","pdf_page":3,"raw_title":"053.935 Terbitan Berseri Berbahasa Nordik"}]'::jsonb,
            3,
            'Terbitan Berseri Umum Berbahasa Jerman
Terbitan Berseri Umum Berbahasa Prancis, Oksitan, Katalan'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '055.992'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '055.992',
            'Terbitan Berseri Berbahasa Friulia',
            NULL,
            '055.992 Terbitan Berseri Berbahasa Friulia',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '055.99' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Terbitan Berseri Umum Berbahasa Jerman"}]'::jsonb,
            '[{"pdf_file":"Kelas 050-059.pdf","pdf_page":4,"raw_title":"055.992 Terbitan Berseri Berbahasa Friulia"}]'::jsonb,
            4,
            'Terbitan Berseri Umum Berbahasa Jerman'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '055.994'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '055.994',
            'Terbitan Berseri Berbahasa Ladin',
            NULL,
            '055.994 Terbitan Berseri Berbahasa Ladin',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '055.99' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Terbitan Berseri Umum Berbahasa Jerman"}]'::jsonb,
            '[{"pdf_file":"Kelas 050-059.pdf","pdf_page":4,"raw_title":"055.994 Terbitan Berseri Berbahasa Ladin"}]'::jsonb,
            4,
            'Terbitan Berseri Umum Berbahasa Jerman'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '055.996'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '055.996',
            'Terbitan Berseri Berbahasa Romansch',
            NULL,
            '055.996 Terbitan Berseri Berbahasa Romansch',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '055.99' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Terbitan Berseri Umum Berbahasa Jerman"}]'::jsonb,
            '[{"pdf_file":"Kelas 050-059.pdf","pdf_page":4,"raw_title":"055.996 Terbitan Berseri Berbahasa Romansch"}]'::jsonb,
            4,
            'Terbitan Berseri Umum Berbahasa Jerman'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '057.811'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '057.811',
            'Terbitan Berseri Berbahasa Bulgaria',
            NULL,
            '057.811 Terbitan Berseri Berbahasa Bulgaria',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '057' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Terbitan Berseri Umum Berbahasa Slavia"}]'::jsonb,
            '[{"pdf_file":"Kelas 050-059.pdf","pdf_page":5,"raw_title":"057.811 Terbitan Berseri Berbahasa Bulgaria"}]'::jsonb,
            5,
            'Terbitan Berseri Umum Berbahasa Slavia'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '057.819'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '057.819',
            'Terbitan Berseri Berbahasa Macedonia',
            NULL,
            '057.819 Terbitan Berseri Berbahasa Macedonia',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '057' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Terbitan Berseri Umum Berbahasa Slavia"}]'::jsonb,
            '[{"pdf_file":"Kelas 050-059.pdf","pdf_page":5,"raw_title":"057.819 Terbitan Berseri Berbahasa Macedonia"}]'::jsonb,
            5,
            'Terbitan Berseri Umum Berbahasa Slavia'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '057.839'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '057.839',
            'Terbitan Berseri Berbahasa Bosnia',
            NULL,
            '057.839 Terbitan Berseri Berbahasa Bosnia',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '057.83' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Terbitan Berseri Umum Berbahasa Slavia"}]'::jsonb,
            '[{"pdf_file":"Kelas 050-059.pdf","pdf_page":5,"raw_title":"057.839 Terbitan Berseri Berbahasa Bosnia"}]'::jsonb,
            5,
            'Terbitan Berseri Umum Berbahasa Slavia'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '058.691'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '058.691',
            'Terbitan Berseri Berbahasa Islandia',
            NULL,
            '058.691 Terbitan Berseri Berbahasa Islandia',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '058' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Terbitan Berseri Umum Berbahasa Slavia"}]'::jsonb,
            '[{"pdf_file":"Kelas 050-059.pdf","pdf_page":6,"raw_title":"058.691 Terbitan Berseri Berbahasa Islandia"}]'::jsonb,
            6,
            'Terbitan Berseri Umum Berbahasa Slavia'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '058.699'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '058.699',
            'Terbitan Berseri Berbahasa Faroe',
            NULL,
            '058.699 Terbitan Berseri Berbahasa Faroe',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '058' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Terbitan Berseri Umum Berbahasa Slavia"}]'::jsonb,
            '[{"pdf_file":"Kelas 050-059.pdf","pdf_page":6,"raw_title":"058.699 Terbitan Berseri Berbahasa Faroe"}]'::jsonb,
            6,
            'Terbitan Berseri Umum Berbahasa Slavia'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '059.995'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '059.995',
            'Terbitan Berseri Umum dalam Bahasa-bahasa Papua',
            NULL,
            '059.995 Terbitan Berseri Umum dalam Bahasa-bahasa Papua',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '059' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Terbitan Berseri Umum Berbahasa Slavia"},{"type":"note","text":"Terbitan berseri berbahasa Halmahera Selatan, terbitan berseri umum berbahasa Papua Barat masuk ke kelas ini."},{"type":"note","text":"Begitu juga majalah dalam bahasa-bahasa Papua, jurnal dalam bahasa-bahasa Papua, buletin dalam bahasa-bahasa Papua."},{"type":"note","text":"Begitu juga majalah berbahasa Halmahera Selatan, jurnal berbahasa Halmahera Selatan, buletin berbahasa Halmahera Selatan."},{"type":"note","text":"Begitu juga majalah berbahasa Papua Barat, jurnal berbahasa Papua Barat, buletin berbahasa Papua Barat."}]'::jsonb,
            '[{"pdf_file":"Kelas 050-059.pdf","pdf_page":9,"raw_title":"059.995 Terbitan Berseri Umum dalam Bahasa-bahasa Papua"}]'::jsonb,
            9,
            'Terbitan Berseri Umum Berbahasa Slavia
Terbitan berseri berbahasa Halmahera Selatan, terbitan berseri umum berbahasa Papua Barat masuk ke kelas ini.
Begitu juga majalah dalam bahasa-bahasa Papua, jurnal dalam bahasa-bahasa Papua, buletin dalam bahasa-bahasa Papua.
Begitu juga majalah berbahasa Halmahera Selatan, jurnal berbahasa Halmahera Selatan, buletin berbahasa Halmahera Selatan.
Begitu juga majalah berbahasa Papua Barat, jurnal berbahasa Papua Barat, buletin berbahasa Papua Barat.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '068.598'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '068.598',
            'Organisasi-organisasi Umum di Indonesia',
            NULL,
            '068.598 Organisasi-organisasi Umum di Indonesia',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '068' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Organisasi-organisasi Umum di Spanyol, Andorra, Gibraltar, Portugal"},{"type":"note","text":"Tambahkan pada nomor dasar 068 notasi dari Tabel 2 Perluasan Wilayah Indonesia untuk lokasi yang lebih rinci."},{"type":"example","text":"Contoh: organisasi umum di Palangka Raya 068.5983441."}]'::jsonb,
            '[{"pdf_file":"Kelas 060-069.pdf","pdf_page":3,"raw_title":"068.598 Organisasi-organisasi Umum di Indonesia"}]'::jsonb,
            3,
            'Organisasi-organisasi Umum di Spanyol, Andorra, Gibraltar, Portugal
Tambahkan pada nomor dasar 068 notasi dari Tabel 2 Perluasan Wilayah Indonesia untuk lokasi yang lebih rinci.
Contoh: organisasi umum di Palangka Raya 068.5983441.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '069.132'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '069.132',
            'Benda-benda Museum',
            NULL,
            '069.132 Benda-benda Museum',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '069.1' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Museologi"}]'::jsonb,
            '[{"pdf_file":"Kelas 060-069.pdf","pdf_page":4,"raw_title":"069.132 Benda-benda Museum"}]'::jsonb,
            4,
            'Museologi'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '070.025'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '070.025',
            'Direktori Jurnalisme, Direktori Jurnalistik, Direktori Media Berita, Direktori Penerbitan',
            NULL,
            '070.025 Direktori Jurnalisme, Direktori Jurnalistik, Direktori Media Berita, Direktori Penerbitan',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '070.02' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Media Berita, Jurnalisme, Penerbitan"}]'::jsonb,
            '[{"pdf_file":"Kelas 070-079.pdf","pdf_page":1,"raw_title":"070.025 Direktori Jurnalisme, Direktori Jurnalistik, Direktori Media Berita, Direktori Penerbitan"}]'::jsonb,
            1,
            'Media Berita, Jurnalisme, Penerbitan'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '070.072'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '070.072',
            'Riset Penelitian Jurnalisme',
            NULL,
            '070.072 Riset Penelitian Jurnalisme',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '070.07' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Media Berita, Jurnalisme, Penerbitan"},{"type":"note","text":"Riset penelitian jurnalistik masuk ke kelas ini."}]'::jsonb,
            '[{"pdf_file":"Kelas 070-079.pdf","pdf_page":1,"raw_title":"070.072 Riset Penelitian Jurnalisme"}]'::jsonb,
            1,
            'Media Berita, Jurnalisme, Penerbitan
Riset penelitian jurnalistik masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '070.172'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '070.172',
            'Surat Kabar, Koran',
            NULL,
            '070.172 Surat Kabar, Koran',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '070.17' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Media Berita, Jurnalisme, Penerbitan"}]'::jsonb,
            '[{"pdf_file":"Kelas 070-079.pdf","pdf_page":2,"raw_title":"070.172 Surat Kabar, Koran"}]'::jsonb,
            2,
            'Media Berita, Jurnalisme, Penerbitan'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '070.175'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '070.175',
            'Surat-surat Berita',
            NULL,
            '070.175 Surat-surat Berita',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '070.17' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Media Berita, Jurnalisme, Penerbitan"}]'::jsonb,
            '[{"pdf_file":"Kelas 070-079.pdf","pdf_page":2,"raw_title":"070.175 Surat-surat Berita"}]'::jsonb,
            2,
            'Media Berita, Jurnalisme, Penerbitan'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '070.194'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '070.194',
            'Jurnalisme Radio',
            NULL,
            '070.194 Jurnalisme Radio',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '070.1' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Media Berita, Jurnalisme, Penerbitan"}]'::jsonb,
            '[{"pdf_file":"Kelas 070-079.pdf","pdf_page":2,"raw_title":"070.194 Jurnalisme Radio"}]'::jsonb,
            2,
            'Media Berita, Jurnalisme, Penerbitan'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '070.195'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '070.195',
            'Jurnalisme Televisi',
            NULL,
            '070.195 Jurnalisme Televisi',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '070.1' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Media Berita, Jurnalisme, Penerbitan"}]'::jsonb,
            '[{"pdf_file":"Kelas 070-079.pdf","pdf_page":2,"raw_title":"070.195 Jurnalisme Televisi"}]'::jsonb,
            2,
            'Media Berita, Jurnalisme, Penerbitan'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '070.408'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '070.408',
            'Jurnalisme oleh Kelompok Tertentu',
            NULL,
            '070.408 Jurnalisme oleh Kelompok Tertentu',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '070.4' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Media Berita, Jurnalisme, Penerbitan"},{"type":"note","text":"Jurnalisme oleh kelompok orang tertentu, jurnalisme oleh kelompok profesi tertentu, jurnalisme oleh kelompok agama tertentu,"},{"type":"note","text":"jurnalisme oleh kelompok etnis tertentu masuk ke kelas ini."},{"type":"note","text":"Begitu juga jurnalisme warga."}]'::jsonb,
            '[{"pdf_file":"Kelas 070-079.pdf","pdf_page":2,"raw_title":"070.408 Jurnalisme oleh Kelompok Tertentu"}]'::jsonb,
            2,
            'Media Berita, Jurnalisme, Penerbitan
Jurnalisme oleh kelompok orang tertentu, jurnalisme oleh kelompok profesi tertentu, jurnalisme oleh kelompok agama tertentu,
jurnalisme oleh kelompok etnis tertentu masuk ke kelas ini.
Begitu juga jurnalisme warga.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '070.431'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '070.431',
            'Sumber Berita',
            NULL,
            '070.431 Sumber Berita',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '070.43' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Media Berita, Jurnalisme, Penerbitan"}]'::jsonb,
            '[{"pdf_file":"Kelas 070-079.pdf","pdf_page":3,"raw_title":"070.431 Sumber Berita"}]'::jsonb,
            3,
            'Media Berita, Jurnalisme, Penerbitan'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '070.433'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '070.433',
            'Reportase Lokal, Berita Lokal',
            NULL,
            '070.433 Reportase Lokal, Berita Lokal',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '070.43' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Media Berita, Jurnalisme, Penerbitan"},{"type":"note","text":"Reportase nasional, berita nasional masuk ke kelas ini."}]'::jsonb,
            '[{"pdf_file":"Kelas 070-079.pdf","pdf_page":3,"raw_title":"070.433 Reportase Lokal, Berita Lokal"}]'::jsonb,
            3,
            'Media Berita, Jurnalisme, Penerbitan
Reportase nasional, berita nasional masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '070.435'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '070.435',
            'Kantor Berita',
            NULL,
            '070.435 Kantor Berita',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '070.43' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Media Berita, Jurnalisme, Penerbitan"},{"type":"note","text":"Kantor berita Antara masuk ke kelas ini."}]'::jsonb,
            '[{"pdf_file":"Kelas 070-079.pdf","pdf_page":3,"raw_title":"070.435 Kantor Berita"}]'::jsonb,
            3,
            'Media Berita, Jurnalisme, Penerbitan
Kantor berita Antara masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '070.442'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '070.442',
            'Editorial, Redaksi, Kepengarangan Pers',
            NULL,
            '070.442 Editorial, Redaksi, Kepengarangan Pers',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '070.4' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Media Berita, Jurnalisme, Penerbitan"},{"type":"note","text":"Dewan redaksi masuk ke kelas ini."}]'::jsonb,
            '[{"pdf_file":"Kelas 070-079.pdf","pdf_page":3,"raw_title":"070.442 Editorial, Redaksi, Kepengarangan Pers"}]'::jsonb,
            3,
            'Media Berita, Jurnalisme, Penerbitan
Dewan redaksi masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '070.592'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '070.592',
            'Penerbit Komersial',
            NULL,
            '070.592 Penerbit Komersial',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '070.5' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Media Berita, Jurnalisme, Penerbitan"}]'::jsonb,
            '[{"pdf_file":"Kelas 070-079.pdf","pdf_page":4,"raw_title":"070.592 Penerbit Komersial"}]'::jsonb,
            4,
            'Media Berita, Jurnalisme, Penerbitan'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '070.593'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '070.593',
            'Penerbit Swasta',
            NULL,
            '070.593 Penerbit Swasta',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '070.5' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Media Berita, Jurnalisme, Penerbitan"},{"type":"note","text":"Penerbitan mandiri, penerbit indie masuk ke kelas ini."}]'::jsonb,
            '[{"pdf_file":"Kelas 070-079.pdf","pdf_page":4,"raw_title":"070.593 Penerbit Swasta"}]'::jsonb,
            4,
            'Media Berita, Jurnalisme, Penerbitan
Penerbitan mandiri, penerbit indie masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '070.594'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '070.594',
            'Penerbit Institusional',
            NULL,
            '070.594 Penerbit Institusional',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '070.5' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Media Berita, Jurnalisme, Penerbitan"},{"type":"note","text":"Penerbit perguruan tinggi, penerbit universitas, penerbit organisasi nirlaba masuk ke kelas ini."}]'::jsonb,
            '[{"pdf_file":"Kelas 070-079.pdf","pdf_page":4,"raw_title":"070.594 Penerbit Institusional"}]'::jsonb,
            4,
            'Media Berita, Jurnalisme, Penerbitan
Penerbit perguruan tinggi, penerbit universitas, penerbit organisasi nirlaba masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '070.595'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '070.595',
            'Penerbit Pemerintah',
            NULL,
            '070.595 Penerbit Pemerintah',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '070.5' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Media Berita, Jurnalisme, Penerbitan"}]'::jsonb,
            '[{"pdf_file":"Kelas 070-079.pdf","pdf_page":4,"raw_title":"070.595 Penerbit Pemerintah"}]'::jsonb,
            4,
            'Media Berita, Jurnalisme, Penerbitan'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '072.911'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '072.911',
            'Jurnalisme dan Surat Kabar di Skotlandia',
            NULL,
            '072.911 Jurnalisme dan Surat Kabar di Skotlandia',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '072' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Media Berita, Jurnalisme, Penerbitan"}]'::jsonb,
            '[{"pdf_file":"Kelas 070-079.pdf","pdf_page":5,"raw_title":"072.911 Jurnalisme dan Surat Kabar di Skotlandia"}]'::jsonb,
            5,
            'Media Berita, Jurnalisme, Penerbitan'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '072.915'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '072.915',
            'Jurnalisme dan Surat Kabar di Irlandia',
            NULL,
            '072.915 Jurnalisme dan Surat Kabar di Irlandia',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '072' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Media Berita, Jurnalisme, Penerbitan"}]'::jsonb,
            '[{"pdf_file":"Kelas 070-079.pdf","pdf_page":5,"raw_title":"072.915 Jurnalisme dan Surat Kabar di Irlandia"}]'::jsonb,
            5,
            'Media Berita, Jurnalisme, Penerbitan'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '072.916'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '072.916',
            'Jurnalisme dan Surat Kabar di Irlandia Utara',
            NULL,
            '072.916 Jurnalisme dan Surat Kabar di Irlandia Utara',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '072' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Media Berita, Jurnalisme, Penerbitan"}]'::jsonb,
            '[{"pdf_file":"Kelas 070-079.pdf","pdf_page":5,"raw_title":"072.916 Jurnalisme dan Surat Kabar di Irlandia Utara"}]'::jsonb,
            5,
            'Media Berita, Jurnalisme, Penerbitan'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '072.929'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '072.929',
            'Jurnalisme dan Surat Kabar di Wales',
            NULL,
            '072.929 Jurnalisme dan Surat Kabar di Wales',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '072' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Media Berita, Jurnalisme, Penerbitan"},{"type":"note","text":"Jurnalisme dan Surat Kabar di Jerman dan Eropa Tengah"}]'::jsonb,
            '[{"pdf_file":"Kelas 070-079.pdf","pdf_page":5,"raw_title":"072.929 Jurnalisme dan Surat Kabar di Wales"}]'::jsonb,
            5,
            'Media Berita, Jurnalisme, Penerbitan
Jurnalisme dan Surat Kabar di Jerman dan Eropa Tengah'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '079.598'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '079.598',
            'Jurnalisme dan Surat Kabar di Indonesia',
            NULL,
            '079.598 Jurnalisme dan Surat Kabar di Indonesia',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '079' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Media Berita, Jurnalisme, Penerbitan"},{"type":"note","text":"Tambahkan pada nomor dasar 079 notasi dari Tabel 2 Perluasan Wilayah Indonesia untuk lokasi yang lebih rinci."},{"type":"example","text":"Contoh: harian umum Republika terbit di Jakarta 079.59822, harian umum Jawa Pos terbit di Surabaya 079.5982861, jurnalisme di"},{"type":"note","text":"Makassar 079.5984771."}]'::jsonb,
            '[{"pdf_file":"Kelas 070-079.pdf","pdf_page":7,"raw_title":"079.598 Jurnalisme dan Surat Kabar di Indonesia"}]'::jsonb,
            7,
            'Media Berita, Jurnalisme, Penerbitan
Tambahkan pada nomor dasar 079 notasi dari Tabel 2 Perluasan Wilayah Indonesia untuk lokasi yang lebih rinci.
Contoh: harian umum Republika terbit di Jakarta 079.59822, harian umum Jawa Pos terbit di Surabaya 079.5982861, jurnalisme di
Makassar 079.5984771.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '083.931'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '083.931',
            'Kumpulan Koleksi Umum Berbahasa Belanda',
            NULL,
            '083.931 Kumpulan Koleksi Umum Berbahasa Belanda',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '083' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kumpulan Koleksi Umum"}]'::jsonb,
            '[{"pdf_file":"Kelas 080-089.pdf","pdf_page":2,"raw_title":"083.931 Kumpulan Koleksi Umum Berbahasa Belanda"}]'::jsonb,
            2,
            'Kumpulan Koleksi Umum'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '083.934'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '083.934',
            'Kumpulan Koleksi Umum Berbahasa Plattdeutsch',
            NULL,
            '083.934 Kumpulan Koleksi Umum Berbahasa Plattdeutsch',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '083' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kumpulan Koleksi Umum"}]'::jsonb,
            '[{"pdf_file":"Kelas 080-089.pdf","pdf_page":2,"raw_title":"083.934 Kumpulan Koleksi Umum Berbahasa Plattdeutsch"}]'::jsonb,
            2,
            'Kumpulan Koleksi Umum'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '083.935'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '083.935',
            'Kumpulan Koleksi Umum Berbahasa Nordik',
            NULL,
            '083.935 Kumpulan Koleksi Umum Berbahasa Nordik',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '083' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kumpulan Koleksi Umum"},{"type":"note","text":"Kumpulan Koleksi Umum Berbahasa Prancis, Oksitan, Katalan"}]'::jsonb,
            '[{"pdf_file":"Kelas 080-089.pdf","pdf_page":2,"raw_title":"083.935 Kumpulan Koleksi Umum Berbahasa Nordik"}]'::jsonb,
            2,
            'Kumpulan Koleksi Umum
Kumpulan Koleksi Umum Berbahasa Prancis, Oksitan, Katalan'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '085.992'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '085.992',
            'Kumpulan Koleksi Umum Berbahasa Friulia',
            NULL,
            '085.992 Kumpulan Koleksi Umum Berbahasa Friulia',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '085.99' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kumpulan Koleksi Umum"}]'::jsonb,
            '[{"pdf_file":"Kelas 080-089.pdf","pdf_page":3,"raw_title":"085.992 Kumpulan Koleksi Umum Berbahasa Friulia"}]'::jsonb,
            3,
            'Kumpulan Koleksi Umum'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '085.994'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '085.994',
            'Kumpulan Koleksi Umum Berbahasa Ladin',
            NULL,
            '085.994 Kumpulan Koleksi Umum Berbahasa Ladin',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '085.99' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kumpulan Koleksi Umum"}]'::jsonb,
            '[{"pdf_file":"Kelas 080-089.pdf","pdf_page":3,"raw_title":"085.994 Kumpulan Koleksi Umum Berbahasa Ladin"}]'::jsonb,
            3,
            'Kumpulan Koleksi Umum'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '085.996'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '085.996',
            'Kumpulan Koleksi Umum Berbahasa Romansch',
            NULL,
            '085.996 Kumpulan Koleksi Umum Berbahasa Romansch',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '085.99' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kumpulan Koleksi Umum"}]'::jsonb,
            '[{"pdf_file":"Kelas 080-089.pdf","pdf_page":3,"raw_title":"085.996 Kumpulan Koleksi Umum Berbahasa Romansch"}]'::jsonb,
            3,
            'Kumpulan Koleksi Umum'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '087.811'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '087.811',
            'Kumpulan Koleksi Umum Berbahasa Bulgaria',
            NULL,
            '087.811 Kumpulan Koleksi Umum Berbahasa Bulgaria',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '087' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kumpulan Koleksi Umum Berbahasa Spanyol, Portugis, Galisia"}]'::jsonb,
            '[{"pdf_file":"Kelas 080-089.pdf","pdf_page":4,"raw_title":"087.811 Kumpulan Koleksi Umum Berbahasa Bulgaria"}]'::jsonb,
            4,
            'Kumpulan Koleksi Umum Berbahasa Spanyol, Portugis, Galisia'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '087.819'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '087.819',
            'Kumpulan Koleksi Umum Berbahasa Macedonia',
            NULL,
            '087.819 Kumpulan Koleksi Umum Berbahasa Macedonia',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '087' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kumpulan Koleksi Umum Berbahasa Spanyol, Portugis, Galisia"}]'::jsonb,
            '[{"pdf_file":"Kelas 080-089.pdf","pdf_page":4,"raw_title":"087.819 Kumpulan Koleksi Umum Berbahasa Macedonia"}]'::jsonb,
            4,
            'Kumpulan Koleksi Umum Berbahasa Spanyol, Portugis, Galisia'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '087.839'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '087.839',
            'Kumpulan Koleksi Umum Berbahasa Bosnia',
            NULL,
            '087.839 Kumpulan Koleksi Umum Berbahasa Bosnia',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '087.83' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kumpulan Koleksi Umum Berbahasa Spanyol, Portugis, Galisia"}]'::jsonb,
            '[{"pdf_file":"Kelas 080-089.pdf","pdf_page":5,"raw_title":"087.839 Kumpulan Koleksi Umum Berbahasa Bosnia"}]'::jsonb,
            5,
            'Kumpulan Koleksi Umum Berbahasa Spanyol, Portugis, Galisia'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '088.691'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '088.691',
            'Kumpulan Koleksi Umum Berbahasa Islandia',
            NULL,
            '088.691 Kumpulan Koleksi Umum Berbahasa Islandia',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '088' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kumpulan Koleksi Umum Berbahasa Spanyol, Portugis, Galisia"}]'::jsonb,
            '[{"pdf_file":"Kelas 080-089.pdf","pdf_page":5,"raw_title":"088.691 Kumpulan Koleksi Umum Berbahasa Islandia"}]'::jsonb,
            5,
            'Kumpulan Koleksi Umum Berbahasa Spanyol, Portugis, Galisia'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '088.699'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '088.699',
            'Kumpulan Koleksi Umum Berbahasa Faroe',
            NULL,
            '088.699 Kumpulan Koleksi Umum Berbahasa Faroe',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '088' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kumpulan Koleksi Umum Berbahasa Spanyol, Portugis, Galisia"}]'::jsonb,
            '[{"pdf_file":"Kelas 080-089.pdf","pdf_page":5,"raw_title":"088.699 Kumpulan Koleksi Umum Berbahasa Faroe"}]'::jsonb,
            5,
            'Kumpulan Koleksi Umum Berbahasa Spanyol, Portugis, Galisia'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '004.0151'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '004.0151',
            'Prinsip Matematika dalam Ilmu Komputer',
            'Computers Mathematical Principles',
            '004.0151 Computers Mathematical Principles/Prinsip Matematika dalam Ilmu Komputer',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '004.01' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sytems (Sistem)"},{"type":"see_also","text":"Lihat juga 519 untuk matematika terapan"}]'::jsonb,
            '[{"pdf_file":"Kelas 000-009.pdf","pdf_page":6,"raw_title":"004.0151 Computers Mathematical Principles/Prinsip Matematika dalam Ilmu Komputer"}]'::jsonb,
            6,
            'Sytems (Sistem)
Lihat juga 519 untuk matematika terapan'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '004.0288'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '004.0288',
            'Perawatan Komputer, Reparasi Komputer',
            'Computer Maintenance',
            '004.0288 Computer Maintenance/Perawatan Komputer, Reparasi Komputer',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '004.028' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sytems (Sistem)"},{"type":"scope_note","text":"Kelaskan di sini perakitan hardware, merakit komputer"},{"type":"exclusion_note","text":"Jangan gunakan untuk perawatan software; kelaskan di nomor 005.16"},{"type":"see_also","text":"Lihat juga 621.392 untuk bahasa deskripsi hardware"}]'::jsonb,
            '[{"pdf_file":"Kelas 000-009.pdf","pdf_page":7,"raw_title":"004.0288 Computer Maintenance/Perawatan Komputer, Reparasi Komputer"}]'::jsonb,
            7,
            'Sytems (Sistem)
Kelaskan di sini perakitan hardware, merakit komputer
Jangan gunakan untuk perawatan software; kelaskan di nomor 005.16
Lihat juga 621.392 untuk bahasa deskripsi hardware'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '004.6782'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '004.6782',
            'Komputasi Awan, Teknik Komputasi Awan',
            'Cloud Computing, Cloud Technology',
            '004.6782 Cloud Computing, Cloud Technology/Komputasi Awan, Teknik Komputasi Awan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '004.678' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sytems (Sistem)"}]'::jsonb,
            '[{"pdf_file":"Kelas 000-009.pdf","pdf_page":12,"raw_title":"004.6782 Cloud Computing, Cloud Technology/Komputasi Awan, Teknik Komputasi Awan"}]'::jsonb,
            12,
            'Sytems (Sistem)'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '005.1068'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '005.1068',
            'Manajemen Pemrograman Komputer',
            'Computer Programming Management',
            '005.1068 Computer Programming Management/Manajemen Pemrograman Komputer',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '005.1' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sytems (Sistem)"}]'::jsonb,
            '[{"pdf_file":"Kelas 000-009.pdf","pdf_page":14,"raw_title":"005.1068 Computer Programming Management/Manajemen Pemrograman Komputer"}]'::jsonb,
            14,
            'Sytems (Sistem)'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '005.1072'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '005.1072',
            'Riset Penelitian Pemrograman Komputer',
            'Research of Computer Programming',
            '005.1072 Research of Computer Programming/Riset Penelitian Pemrograman Komputer',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '005.107' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sytems (Sistem)"},{"type":"scope_note","text":"Kelaskan di sini eksperimen pemrograman komputer"}]'::jsonb,
            '[{"pdf_file":"Kelas 000-009.pdf","pdf_page":14,"raw_title":"005.1072 Research of Computer Programming/Riset Penelitian Pemrograman Komputer"}]'::jsonb,
            14,
            'Sytems (Sistem)
Kelaskan di sini eksperimen pemrograman komputer'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '005.1092'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '005.1092',
            'Programmer Komputer',
            'Computer Programmers',
            '005.1092 Computer Programmers/Programmer Komputer',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '005.109' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sytems (Sistem)"},{"type":"note","text":"Nomor opsional: 920.90051 biografi programmer komputer"},{"type":"scope_note","text":"Kelaskan di sini biografi programmer, ahli pemrograman, biografi hacker/peretas"},{"type":"see_also","text":"Lihat juga 004.092 untuk ahli komputer"},{"type":"see_also","text":"Lihat juga 920.9004 untuk biografi ahli komputer"},{"type":"note","text":"Special Programming (Pemrograman Khusus)"}]'::jsonb,
            '[{"pdf_file":"Kelas 000-009.pdf","pdf_page":15,"raw_title":"005.1092 Computer Programmers/Programmer Komputer"}]'::jsonb,
            15,
            'Sytems (Sistem)
Nomor opsional: 920.90051 biografi programmer komputer
Kelaskan di sini biografi programmer, ahli pemrograman, biografi hacker/peretas
Lihat juga 004.092 untuk ahli komputer
Lihat juga 920.9004 untuk biografi ahli komputer
Special Programming (Pemrograman Khusus)'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '005.2752'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '005.2752',
            'Pemrograman Java',
            'Programming in Java',
            '005.2752 Programming in Java/Pemrograman Java',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '005.275' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sytems (Sistem)"}]'::jsonb,
            '[{"pdf_file":"Kelas 000-009.pdf","pdf_page":18,"raw_title":"005.2752 Programming in Java/Pemrograman Java"}]'::jsonb,
            18,
            'Sytems (Sistem)'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '005.30218'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '005.30218',
            'Standar Pemrograman',
            'Standards for Programming',
            '005.30218 Standards for Programming/Standar Pemrograman',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '005.3' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sytems (Sistem)"}]'::jsonb,
            '[{"pdf_file":"Kelas 000-009.pdf","pdf_page":19,"raw_title":"005.30218 Standards for Programming/Standar Pemrograman"}]'::jsonb,
            19,
            'Sytems (Sistem)'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '005.30287'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '005.30287',
            'Evaluasi Perangkat Lunak',
            'Software Evaluation',
            '005.30287 Software Evaluation/Evaluasi Perangkat Lunak',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '005.3' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sytems (Sistem)"},{"type":"see_also","text":"Lihat juga 005.14 untuk verifikasi, uji coba, pengukuran perangkat lunak"}]'::jsonb,
            '[{"pdf_file":"Kelas 000-009.pdf","pdf_page":19,"raw_title":"005.30287 Software Evaluation/Evaluasi Perangkat Lunak"}]'::jsonb,
            19,
            'Sytems (Sistem)
Lihat juga 005.14 untuk verifikasi, uji coba, pengukuran perangkat lunak'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '005.3029'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '005.3029',
            'Perangkat Lunak Komersial',
            'Commercial Miscellany, Proprietary Software, Licensed Software',
            '005.3029 Commercial Miscellany, Proprietary Software, Licensed Software/Perangkat Lunak Komersial',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '005.3' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sytems (Sistem)"},{"type":"scope_note","text":"Kelaskan di sini semua hal yang berkaitan dengan lisensi perangkat lunak"},{"type":"inclusion_note","text":"Termasuk free software open source, software open source/perangkat lunak berkode sumber terbuka, freeware/perangkat lunak bebas berbayar"}]'::jsonb,
            '[{"pdf_file":"Kelas 000-009.pdf","pdf_page":19,"raw_title":"005.3029 Commercial Miscellany, Proprietary Software, Licensed Software/Perangkat Lunak Komersial"}]'::jsonb,
            19,
            'Sytems (Sistem)
Kelaskan di sini semua hal yang berkaitan dengan lisensi perangkat lunak
Termasuk free software open source, software open source/perangkat lunak berkode sumber terbuka, freeware/perangkat lunak bebas berbayar'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '005.3682'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '005.3682',
            'Perangkat Lunak Sistem Operasi Tertentu',
            'Programs for Specific Operating Systems',
            '005.3682 Programs for Specific Operating Systems/Perangkat Lunak Sistem Operasi Tertentu',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '005.36' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sytems (Sistem)"},{"type":"scope_note","text":"Kelaskan di sini MS-DOS"}]'::jsonb,
            '[{"pdf_file":"Kelas 000-009.pdf","pdf_page":19,"raw_title":"005.3682 Programs for Specific Operating Systems/Perangkat Lunak Sistem Operasi Tertentu"}]'::jsonb,
            19,
            'Sytems (Sistem)
Kelaskan di sini MS-DOS'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '005.3684'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '005.3684',
            'Perangkat Lunak Sistem Operasi Antarmuka Tertentu',
            'Programs for Specific Operating Systems User Interfaces',
            '005.3684 Programs for Specific Operating Systems User Interfaces/Perangkat Lunak Sistem Operasi Antarmuka Tertentu',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '005.36' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sytems (Sistem)"}]'::jsonb,
            '[{"pdf_file":"Kelas 000-009.pdf","pdf_page":19,"raw_title":"005.3684 Programs for Specific Operating Systems User Interfaces/Perangkat Lunak Sistem Operasi Antarmuka Tertentu"}]'::jsonb,
            19,
            'Sytems (Sistem)'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '005.740285'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '005.740285',
            'Aplikasi Komputer Database',
            'Database Computer Applications',
            '005.740285 Database Computer Applications/Aplikasi Komputer Database',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '005.74' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sytems (Sistem)"},{"type":"example","text":"Contoh: Microsoft Access, OpenOffice Base, MySQL, Oracle, SQLserver, MariaDB, dan lain-lain"}]'::jsonb,
            '[{"pdf_file":"Kelas 000-009.pdf","pdf_page":22,"raw_title":"005.740285 Database Computer Applications/Aplikasi Komputer Database"}]'::jsonb,
            22,
            'Sytems (Sistem)
Contoh: Microsoft Access, OpenOffice Base, MySQL, Oracle, SQLserver, MariaDB, dan lain-lain'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '005.7402854678'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '005.7402854678',
            'Database Web',
            'Web Database',
            '005.7402854678 Web Database/Database Web',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '005.740285' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sytems (Sistem)"}]'::jsonb,
            '[{"pdf_file":"Kelas 000-009.pdf","pdf_page":22,"raw_title":"005.7402854678 Web Database/Database Web"}]'::jsonb,
            22,
            'Sytems (Sistem)'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '011.299221'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '011.299221',
            'Bibliografi Umum Berbahasa Indonesia, Katalog Umum Berbahasa Indonesia',
            NULL,
            '011.299221 Bibliografi Umum Berbahasa Indonesia, Katalog Umum Berbahasa Indonesia',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '011.2' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"note","text":"Nomor opsional: 011.21 bibliografi dan katalog umum berbahasa Indonesia."},{"type":"note","text":"Berdasarkan instruksi Tabel 6 DDC Edisi 23 halaman 728 Opsi B notasi -1 dapat digunakan untuk bahasa tertentu termasuk bahasa"},{"type":"note","text":"Indonesia dan apabila notasi -1 digunakan untuk bahasa Indonesia maka gunakan notasi -91 untuk bahasa Indo-Eropa."},{"type":"note","text":"Lebih direkomendasikan menggunakan 011.299221 untuk bibliografi dan katalog umum berbahasa Indonesia."}]'::jsonb,
            '[{"pdf_file":"Kelas 010-019.pdf","pdf_page":2,"raw_title":"011.299221 Bibliografi Umum Berbahasa Indonesia, Katalog Umum Berbahasa Indonesia"}]'::jsonb,
            2,
            'Nomor opsional: 011.21 bibliografi dan katalog umum berbahasa Indonesia.
Berdasarkan instruksi Tabel 6 DDC Edisi 23 halaman 728 Opsi B notasi -1 dapat digunakan untuk bahasa tertentu termasuk bahasa
Indonesia dan apabila notasi -1 digunakan untuk bahasa Indonesia maka gunakan notasi -91 untuk bahasa Indo-Eropa.
Lebih direkomendasikan menggunakan 011.299221 untuk bibliografi dan katalog umum berbahasa Indonesia.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '014.99221'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '014.99221',
            'Bibliografi Anonim dan Pseudonim di Indonesia, Katalog Anonim dan Pseudonim di Indonesia',
            NULL,
            '014.99221 Bibliografi Anonim dan Pseudonim di Indonesia, Katalog Anonim dan Pseudonim di Indonesia',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '014' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"note","text":"Nomor opsional: 014.1 bibliografi dan katalog anonim dan pseudonim di Indonesia."},{"type":"note","text":"Berdasarkan instruksi Tabel 6 DDC Edisi 23 halaman 728 Opsi B notasi -1 dapat digunakan untuk bahasa tertentu termasuk bahasa"},{"type":"note","text":"Indonesia dan apabila notasi -1 digunakan untuk bahasa Indonesia maka gunakan notasi -91 untuk bahasa Indo-Eropa."},{"type":"note","text":"Lebih direkomendasikan menggunakan 014.99221 untuk bibliografi dan Katalog anonim dan pseudonim di Indonesia."}]'::jsonb,
            '[{"pdf_file":"Kelas 010-019.pdf","pdf_page":4,"raw_title":"014.99221 Bibliografi Anonim dan Pseudonim di Indonesia, Katalog Anonim dan Pseudonim di Indonesia"}]'::jsonb,
            4,
            'Nomor opsional: 014.1 bibliografi dan katalog anonim dan pseudonim di Indonesia.
Berdasarkan instruksi Tabel 6 DDC Edisi 23 halaman 728 Opsi B notasi -1 dapat digunakan untuk bahasa tertentu termasuk bahasa
Indonesia dan apabila notasi -1 digunakan untuk bahasa Indonesia maka gunakan notasi -91 untuk bahasa Indo-Eropa.
Lebih direkomendasikan menggunakan 014.99221 untuk bibliografi dan Katalog anonim dan pseudonim di Indonesia.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '016.780266'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '016.780266',
            'Diskografi Musik',
            NULL,
            '016.780266 Diskografi Musik',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '016' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[]'::jsonb,
            '[{"pdf_file":"Kelas 010-019.pdf","pdf_page":5,"raw_title":"016.780266 Diskografi Musik"}]'::jsonb,
            5,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '020.622598'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '020.622598',
            'Organisasi Perpustakaan di Indonesia',
            NULL,
            '020.622598 Organisasi Perpustakaan di Indonesia',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '020.622' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"note","text":"Organisasi arsip dan kearsipan di Indonesia masuk ke kelas ini."},{"type":"note","text":"Begitu juga Ikatan Pustakawan Indonesia/IPI, Asosiasi Tenaga Perpustakaan Sekolah Indonesia/Atpusi."},{"type":"note","text":"Tambahkan pada nomor dasar 020.622 notasi dari Tabel 2 Perluasan Wilayah Indonesia untuk lokasi yang lebih rinci."},{"type":"example","text":"Contoh: Ikatan Pustakawan Indonesia Kota Surabaya 020.6225982861, Asosiasi Tenaga Perpustakaan Sekolah Indonesia Kabupaten"},{"type":"note","text":"Banyuwangi 020.6225982882."}]'::jsonb,
            '[{"pdf_file":"Kelas 020-029.pdf","pdf_page":2,"raw_title":"020.622598 Organisasi Perpustakaan di Indonesia"}]'::jsonb,
            2,
            'Organisasi arsip dan kearsipan di Indonesia masuk ke kelas ini.
Begitu juga Ikatan Pustakawan Indonesia/IPI, Asosiasi Tenaga Perpustakaan Sekolah Indonesia/Atpusi.
Tambahkan pada nomor dasar 020.622 notasi dari Tabel 2 Perluasan Wilayah Indonesia untuk lokasi yang lebih rinci.
Contoh: Ikatan Pustakawan Indonesia Kota Surabaya 020.6225982861, Asosiasi Tenaga Perpustakaan Sekolah Indonesia Kabupaten
Banyuwangi 020.6225982882.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '025.0422'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '025.0422',
            'Situs Web Perpustakaan',
            NULL,
            '025.0422 Situs Web Perpustakaan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '025.042' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manajemen Personalia Perpustakaan"}]'::jsonb,
            '[{"pdf_file":"Kelas 020-029.pdf","pdf_page":6,"raw_title":"025.0422 Situs Web Perpustakaan"}]'::jsonb,
            6,
            'Manajemen Personalia Perpustakaan'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '025.04252'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '025.04252',
            'Mesin Pencari di Perpustakaan',
            NULL,
            '025.04252 Mesin Pencari di Perpustakaan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '025.042' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manajemen Personalia Perpustakaan"}]'::jsonb,
            '[{"pdf_file":"Kelas 020-029.pdf","pdf_page":6,"raw_title":"025.04252 Mesin Pencari di Perpustakaan"}]'::jsonb,
            6,
            'Manajemen Personalia Perpustakaan'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '025.29598'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '025.29598',
            'Akuisisi Koleksi di Indonesia',
            NULL,
            '025.29598 Akuisisi Koleksi di Indonesia',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '025.29' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manajemen Personalia Perpustakaan"},{"type":"note","text":"Pengembangan koleksi di Indonesia masuk ke kelas ini."},{"type":"note","text":"Tambahkan pada nomor dasar 025.29 notasi dari Tabel 2 Perluasan Wilayah Indonesia untuk lokasi yang lebih rinci."},{"type":"example","text":"Contoh: akuisisi koleksi di Magetan 025.295982835, pengembangan koleksi di Banyuwangi 025.295982882."}]'::jsonb,
            '[{"pdf_file":"Kelas 020-029.pdf","pdf_page":8,"raw_title":"025.29598 Akuisisi Koleksi di Indonesia"}]'::jsonb,
            8,
            'Manajemen Personalia Perpustakaan
Pengembangan koleksi di Indonesia masuk ke kelas ini.
Tambahkan pada nomor dasar 025.29 notasi dari Tabel 2 Perluasan Wilayah Indonesia untuk lokasi yang lebih rinci.
Contoh: akuisisi koleksi di Magetan 025.295982835, pengembangan koleksi di Banyuwangi 025.295982882.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '027.0598'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '027.0598',
            'Perpustakaan-perpustakaan di Indonesia',
            NULL,
            '027.0598 Perpustakaan-perpustakaan di Indonesia',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '027' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Perpustakaan Umum, Kearsipan Umum, Pusat Informasi Umum"},{"type":"note","text":"Lembaga arsip di Indonesia, pusat informasi di Indonesia masuk ke kelas ini."},{"type":"note","text":"Tambahkan pada nomor dasar 027.0 notasi dari Tabel 2 Perluasan Wilayah Indonesia untuk lokasi yang lebih rinci."},{"type":"example","text":"Contoh: perpustakaan-perpustakaan di DKI Jakarta 027.059822."}]'::jsonb,
            '[{"pdf_file":"Kelas 020-029.pdf","pdf_page":12,"raw_title":"027.0598 Perpustakaan-perpustakaan di Indonesia"}]'::jsonb,
            12,
            'Perpustakaan Umum, Kearsipan Umum, Pusat Informasi Umum
Lembaga arsip di Indonesia, pusat informasi di Indonesia masuk ke kelas ini.
Tambahkan pada nomor dasar 027.0 notasi dari Tabel 2 Perluasan Wilayah Indonesia untuk lokasi yang lebih rinci.
Contoh: perpustakaan-perpustakaan di DKI Jakarta 027.059822.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '027.4598'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '027.4598',
            'Perpustakaan Umum di Indonesia',
            NULL,
            '027.4598 Perpustakaan Umum di Indonesia',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '027.4' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Perpustakaan Umum, Kearsipan Umum, Pusat Informasi Umum"},{"type":"note","text":"Tambahkan pada nomor dasar 027.4 notasi dari Tabel 2 Perluasan Wilayah Indonesia untuk lokasi yang lebih rinci."},{"type":"example","text":"Contoh: perpustakaan umum di DKI Jakarta 027.459822."}]'::jsonb,
            '[{"pdf_file":"Kelas 020-029.pdf","pdf_page":13,"raw_title":"027.4598 Perpustakaan Umum di Indonesia"}]'::jsonb,
            13,
            'Perpustakaan Umum, Kearsipan Umum, Pusat Informasi Umum
Tambahkan pada nomor dasar 027.4 notasi dari Tabel 2 Perluasan Wilayah Indonesia untuk lokasi yang lebih rinci.
Contoh: perpustakaan umum di DKI Jakarta 027.459822.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '027.5598'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '027.5598',
            'Perpustakaan Nasional Republik Indonesia, Perpusnas RI, PNRI',
            NULL,
            '027.5598 Perpustakaan Nasional Republik Indonesia, Perpusnas RI, PNRI',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '027.5' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Perpustakaan Umum, Kearsipan Umum, Pusat Informasi Umum"},{"type":"note","text":"Arsip Nasional Republik Indonesia/ANRI masuk ke kelas ini."}]'::jsonb,
            '[{"pdf_file":"Kelas 020-029.pdf","pdf_page":13,"raw_title":"027.5598 Perpustakaan Nasional Republik Indonesia, Perpusnas RI, PNRI"}]'::jsonb,
            13,
            'Perpustakaan Umum, Kearsipan Umum, Pusat Informasi Umum
Arsip Nasional Republik Indonesia/ANRI masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '027.6251'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '027.6251',
            'Layanan Bercerita untuk Anak, Layanan Mendongeng untuk Anak',
            NULL,
            '027.6251 Layanan Bercerita untuk Anak, Layanan Mendongeng untuk Anak',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '027.625' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Perpustakaan Umum, Kearsipan Umum, Pusat Informasi Umum"}]'::jsonb,
            '[{"pdf_file":"Kelas 020-029.pdf","pdf_page":14,"raw_title":"027.6251 Layanan Bercerita untuk Anak, Layanan Mendongeng untuk Anak"}]'::jsonb,
            14,
            'Perpustakaan Umum, Kearsipan Umum, Pusat Informasi Umum'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '027.7598'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '027.7598',
            'Perpustakaan Perguruan Tinggi di Indonesia, Perpustakaan Universitas di Indonesia',
            NULL,
            '027.7598 Perpustakaan Perguruan Tinggi di Indonesia, Perpustakaan Universitas di Indonesia',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '027.7' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Perpustakaan Umum, Kearsipan Umum, Pusat Informasi Umum"},{"type":"note","text":"Tambahkan pada nomor dasar 027.7 notasi dari Tabel 2 Perluasan Wilayah Indonesia untuk lokasi yang lebih rinci."},{"type":"example","text":"Contoh: perpustakaan perguruan tinggi di Jawa Timur 027.759828."}]'::jsonb,
            '[{"pdf_file":"Kelas 020-029.pdf","pdf_page":15,"raw_title":"027.7598 Perpustakaan Perguruan Tinggi di Indonesia, Perpustakaan Universitas di Indonesia"}]'::jsonb,
            15,
            'Perpustakaan Umum, Kearsipan Umum, Pusat Informasi Umum
Tambahkan pada nomor dasar 027.7 notasi dari Tabel 2 Perluasan Wilayah Indonesia untuk lokasi yang lebih rinci.
Contoh: perpustakaan perguruan tinggi di Jawa Timur 027.759828.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '027.8222'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '027.8222',
            'Perpustakaan Sekolah Dasar',
            NULL,
            '027.8222 Perpustakaan Sekolah Dasar',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '027.8' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Perpustakaan Umum, Kearsipan Umum, Pusat Informasi Umum"}]'::jsonb,
            '[{"pdf_file":"Kelas 020-029.pdf","pdf_page":15,"raw_title":"027.8222 Perpustakaan Sekolah Dasar"}]'::jsonb,
            15,
            'Perpustakaan Umum, Kearsipan Umum, Pusat Informasi Umum'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '027.8223'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '027.8223',
            'Perpustakaan Sekolah Menengah, Perpustakaan Sekolah Lanjutan',
            NULL,
            '027.8223 Perpustakaan Sekolah Menengah, Perpustakaan Sekolah Lanjutan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '027.8' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Perpustakaan Umum, Kearsipan Umum, Pusat Informasi Umum"}]'::jsonb,
            '[{"pdf_file":"Kelas 020-029.pdf","pdf_page":15,"raw_title":"027.8223 Perpustakaan Sekolah Menengah, Perpustakaan Sekolah Lanjutan"}]'::jsonb,
            15,
            'Perpustakaan Umum, Kearsipan Umum, Pusat Informasi Umum'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '027.82598'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '027.82598',
            'Perpustakaan Sekolah di Indonesia',
            NULL,
            '027.82598 Perpustakaan Sekolah di Indonesia',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '027.8' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Perpustakaan Umum, Kearsipan Umum, Pusat Informasi Umum"},{"type":"note","text":"Tambahkan pada nomor dasar 027.82 notasi dari Tabel 2 Perluasan Wilayah Indonesia untuk lokasi yang lebih rinci."},{"type":"example","text":"Contoh: perpustakaan sekolah di Magetan 027.825982835, perpustakaan sekolah di Banyuwangi 027.825982882."}]'::jsonb,
            '[{"pdf_file":"Kelas 020-029.pdf","pdf_page":15,"raw_title":"027.82598 Perpustakaan Sekolah di Indonesia"}]'::jsonb,
            15,
            'Perpustakaan Umum, Kearsipan Umum, Pusat Informasi Umum
Tambahkan pada nomor dasar 027.82 notasi dari Tabel 2 Perluasan Wilayah Indonesia untuk lokasi yang lebih rinci.
Contoh: perpustakaan sekolah di Magetan 027.825982835, perpustakaan sekolah di Banyuwangi 027.825982882.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '035.9982'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '035.9982',
            'Ensiklopedia Berbahasa Sardinia',
            NULL,
            '035.9982 Ensiklopedia Berbahasa Sardinia',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '035.99' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Karya Ensiklopedia Umum"}]'::jsonb,
            '[{"pdf_file":"Kelas 030-039.pdf","pdf_page":3,"raw_title":"035.9982 Ensiklopedia Berbahasa Sardinia"}]'::jsonb,
            3,
            'Karya Ensiklopedia Umum'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '035.9984'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '035.9984',
            'Ensiklopedia Berbahasa Korsica',
            NULL,
            '035.9984 Ensiklopedia Berbahasa Korsica',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '035.99' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Karya Ensiklopedia Umum"}]'::jsonb,
            '[{"pdf_file":"Kelas 030-039.pdf","pdf_page":3,"raw_title":"035.9984 Ensiklopedia Berbahasa Korsica"}]'::jsonb,
            3,
            'Karya Ensiklopedia Umum'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '039.99221'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '039.99221',
            'Ensiklopedia Umum Berbahasa Indonesia',
            NULL,
            '039.99221 Ensiklopedia Umum Berbahasa Indonesia',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '039' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Karya Ensiklopedia Umum"},{"type":"note","text":"Nomor opsional: 031 untuk ensiklopedia berbahasa Indonesia."},{"type":"note","text":"Berdasarkan instruksi Jadwal DDC Edisi 23 Volume 2 halaman 75 Opsi B nomor 031 dapat digunakan untuk ensiklopedia dalam"},{"type":"note","text":"bahasa tertentu termasuk ensiklopedia berbahasa Indonesia dan apabila nomor 031 digunakan untuk ensiklopedia berbahasa"},{"type":"note","text":"Indonesia maka kelaskan ensiklopedia berbahasa Inggris Amerika di nomor 032."},{"type":"note","text":"Lebih direkomendasikan menggunakan 039.99221 untuk ensiklopedia umum berbahasa Indonesia."}]'::jsonb,
            '[{"pdf_file":"Kelas 030-039.pdf","pdf_page":6,"raw_title":"039.99221 Ensiklopedia Umum Berbahasa Indonesia"}]'::jsonb,
            6,
            'Karya Ensiklopedia Umum
Nomor opsional: 031 untuk ensiklopedia berbahasa Indonesia.
Berdasarkan instruksi Jadwal DDC Edisi 23 Volume 2 halaman 75 Opsi B nomor 031 dapat digunakan untuk ensiklopedia dalam
bahasa tertentu termasuk ensiklopedia berbahasa Indonesia dan apabila nomor 031 digunakan untuk ensiklopedia berbahasa
Indonesia maka kelaskan ensiklopedia berbahasa Inggris Amerika di nomor 032.
Lebih direkomendasikan menggunakan 039.99221 untuk ensiklopedia umum berbahasa Indonesia.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '039.99222'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '039.99222',
            'Ensiklopedia Umum Berbahasa Jawa',
            NULL,
            '039.99222 Ensiklopedia Umum Berbahasa Jawa',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '039' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Karya Ensiklopedia Umum"},{"type":"note","text":"Ensiklopedia berbahasa Betawi, ensiklopedia berbahasa Osing masuk ke kelas ini."}]'::jsonb,
            '[{"pdf_file":"Kelas 030-039.pdf","pdf_page":6,"raw_title":"039.99222 Ensiklopedia Umum Berbahasa Jawa"}]'::jsonb,
            6,
            'Karya Ensiklopedia Umum
Ensiklopedia berbahasa Betawi, ensiklopedia berbahasa Osing masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '039.992232'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '039.992232',
            'Ensiklopedia Umum Berbahasa Sunda',
            NULL,
            '039.992232 Ensiklopedia Umum Berbahasa Sunda',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '039' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Karya Ensiklopedia Umum"},{"type":"note","text":"Ensiklopedia berbahasa Baduy masuk ke kelas ini."}]'::jsonb,
            '[{"pdf_file":"Kelas 030-039.pdf","pdf_page":6,"raw_title":"039.992232 Ensiklopedia Umum Berbahasa Sunda"}]'::jsonb,
            6,
            'Karya Ensiklopedia Umum
Ensiklopedia berbahasa Baduy masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '039.992234'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '039.992234',
            'Ensiklopedia Umum Berbahasa Madura',
            NULL,
            '039.992234 Ensiklopedia Umum Berbahasa Madura',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '039' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Karya Ensiklopedia Umum"}]'::jsonb,
            '[{"pdf_file":"Kelas 030-039.pdf","pdf_page":6,"raw_title":"039.992234 Ensiklopedia Umum Berbahasa Madura"}]'::jsonb,
            6,
            'Karya Ensiklopedia Umum'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '039.992238'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '039.992238',
            'Ensiklopedia Umum Berbahasa Bali',
            NULL,
            '039.992238 Ensiklopedia Umum Berbahasa Bali',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '039' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Karya Ensiklopedia Umum"}]'::jsonb,
            '[{"pdf_file":"Kelas 030-039.pdf","pdf_page":6,"raw_title":"039.992238 Ensiklopedia Umum Berbahasa Bali"}]'::jsonb,
            6,
            'Karya Ensiklopedia Umum'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '039.99224'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '039.99224',
            'Ensiklopedia Umum dalam Bahasa-bahasa Sumatera',
            NULL,
            '039.99224 Ensiklopedia Umum dalam Bahasa-bahasa Sumatera',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '039' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Karya Ensiklopedia Umum"}]'::jsonb,
            '[{"pdf_file":"Kelas 030-039.pdf","pdf_page":7,"raw_title":"039.99224 Ensiklopedia Umum dalam Bahasa-bahasa Sumatera"}]'::jsonb,
            7,
            'Karya Ensiklopedia Umum'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '039.992242'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '039.992242',
            'Ensiklopedia Umum Berbahasa Aceh',
            NULL,
            '039.992242 Ensiklopedia Umum Berbahasa Aceh',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '039.99224' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Karya Ensiklopedia Umum"}]'::jsonb,
            '[{"pdf_file":"Kelas 030-039.pdf","pdf_page":7,"raw_title":"039.992242 Ensiklopedia Umum Berbahasa Aceh"}]'::jsonb,
            7,
            'Karya Ensiklopedia Umum'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '039.992244'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '039.992244',
            'Ensiklopedia Umum Berbahasa Minangkabau',
            NULL,
            '039.992244 Ensiklopedia Umum Berbahasa Minangkabau',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '039.99224' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Karya Ensiklopedia Umum"},{"type":"note","text":"Ensiklopedia berbahasa Minang masuk ke kelas ini."}]'::jsonb,
            '[{"pdf_file":"Kelas 030-039.pdf","pdf_page":7,"raw_title":"039.992244 Ensiklopedia Umum Berbahasa Minangkabau"}]'::jsonb,
            7,
            'Karya Ensiklopedia Umum
Ensiklopedia berbahasa Minang masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '039.992246'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '039.992246',
            'Ensiklopedia Umum dalam Bahasa-bahasa Batak',
            NULL,
            '039.992246 Ensiklopedia Umum dalam Bahasa-bahasa Batak',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '039.99224' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Karya Ensiklopedia Umum"}]'::jsonb,
            '[{"pdf_file":"Kelas 030-039.pdf","pdf_page":7,"raw_title":"039.992246 Ensiklopedia Umum dalam Bahasa-bahasa Batak"}]'::jsonb,
            7,
            'Karya Ensiklopedia Umum'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '039.9922462'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '039.9922462',
            'Ensiklopedia Umum Berbahasa Batak Toba',
            NULL,
            '039.9922462 Ensiklopedia Umum Berbahasa Batak Toba',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '039.992246' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Karya Ensiklopedia Umum"}]'::jsonb,
            '[{"pdf_file":"Kelas 030-039.pdf","pdf_page":7,"raw_title":"039.9922462 Ensiklopedia Umum Berbahasa Batak Toba"}]'::jsonb,
            7,
            'Karya Ensiklopedia Umum'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '039.9922466'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '039.9922466',
            'Ensiklopedia Umum Berbahasa Batak Dairi',
            NULL,
            '039.9922466 Ensiklopedia Umum Berbahasa Batak Dairi',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '039.992246' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Karya Ensiklopedia Umum"},{"type":"note","text":"Ensiklopedia berbahasa Pakpak masuk ke kelas ini."}]'::jsonb,
            '[{"pdf_file":"Kelas 030-039.pdf","pdf_page":7,"raw_title":"039.9922466 Ensiklopedia Umum Berbahasa Batak Dairi"}]'::jsonb,
            7,
            'Karya Ensiklopedia Umum
Ensiklopedia berbahasa Pakpak masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '039.992248'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '039.992248',
            'Ensiklopedia Umum Berbahasa Lampung',
            NULL,
            '039.992248 Ensiklopedia Umum Berbahasa Lampung',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '039.99224' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Karya Ensiklopedia Umum"}]'::jsonb,
            '[{"pdf_file":"Kelas 030-039.pdf","pdf_page":7,"raw_title":"039.992248 Ensiklopedia Umum Berbahasa Lampung"}]'::jsonb,
            7,
            'Karya Ensiklopedia Umum'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '039.99225'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '039.99225',
            'Ensiklopedia Umum dalam Bahasa-bahasa Kalimantan',
            NULL,
            '039.99225 Ensiklopedia Umum dalam Bahasa-bahasa Kalimantan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '039' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Karya Ensiklopedia Umum"},{"type":"note","text":"Ensiklopedia berbahasa Dayak, Serawak, Sabah, dan Brunei masuk ke kelas ini."}]'::jsonb,
            '[{"pdf_file":"Kelas 030-039.pdf","pdf_page":7,"raw_title":"039.99225 Ensiklopedia Umum dalam Bahasa-bahasa Kalimantan"}]'::jsonb,
            7,
            'Karya Ensiklopedia Umum
Ensiklopedia berbahasa Dayak, Serawak, Sabah, dan Brunei masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '039.992256'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '039.992256',
            'Ensiklopedia Umum Berbahasa Banjar',
            NULL,
            '039.992256 Ensiklopedia Umum Berbahasa Banjar',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '039.99225' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Karya Ensiklopedia Umum"}]'::jsonb,
            '[{"pdf_file":"Kelas 030-039.pdf","pdf_page":7,"raw_title":"039.992256 Ensiklopedia Umum Berbahasa Banjar"}]'::jsonb,
            7,
            'Karya Ensiklopedia Umum'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '039.99226'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '039.99226',
            'Ensiklopedia Umum dalam Bahasa-bahasa Sulawesi',
            NULL,
            '039.99226 Ensiklopedia Umum dalam Bahasa-bahasa Sulawesi',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '039' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Karya Ensiklopedia Umum"}]'::jsonb,
            '[{"pdf_file":"Kelas 030-039.pdf","pdf_page":7,"raw_title":"039.99226 Ensiklopedia Umum dalam Bahasa-bahasa Sulawesi"}]'::jsonb,
            7,
            'Karya Ensiklopedia Umum'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '039.992262'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '039.992262',
            'Ensiklopedia Umum Berbahasa Bugis',
            NULL,
            '039.992262 Ensiklopedia Umum Berbahasa Bugis',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '039.99226' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Karya Ensiklopedia Umum"}]'::jsonb,
            '[{"pdf_file":"Kelas 030-039.pdf","pdf_page":7,"raw_title":"039.992262 Ensiklopedia Umum Berbahasa Bugis"}]'::jsonb,
            7,
            'Karya Ensiklopedia Umum'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '055.9982'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '055.9982',
            'Terbitan Berseri Berbahasa Sardinia',
            NULL,
            '055.9982 Terbitan Berseri Berbahasa Sardinia',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '055.99' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Terbitan Berseri Umum Berbahasa Jerman"}]'::jsonb,
            '[{"pdf_file":"Kelas 050-059.pdf","pdf_page":4,"raw_title":"055.9982 Terbitan Berseri Berbahasa Sardinia"}]'::jsonb,
            4,
            'Terbitan Berseri Umum Berbahasa Jerman'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '055.9984'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '055.9984',
            'Terbitan Berseri Berbahasa Korsica',
            NULL,
            '055.9984 Terbitan Berseri Berbahasa Korsica',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '055.99' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Terbitan Berseri Umum Berbahasa Jerman"},{"type":"note","text":"Terbitan Berseri Umum Berbahasa Spanyol, Portugis, Galisia"}]'::jsonb,
            '[{"pdf_file":"Kelas 050-059.pdf","pdf_page":4,"raw_title":"055.9984 Terbitan Berseri Berbahasa Korsica"}]'::jsonb,
            4,
            'Terbitan Berseri Umum Berbahasa Jerman
Terbitan Berseri Umum Berbahasa Spanyol, Portugis, Galisia'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '059.99221'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '059.99221',
            'Terbitan Berseri Umum Berbahasa Indonesia, Terbitan Berkala Umum Berbahasa Indonesia',
            NULL,
            '059.99221 Terbitan Berseri Umum Berbahasa Indonesia, Terbitan Berkala Umum Berbahasa Indonesia',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '059' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Terbitan Berseri Umum Berbahasa Slavia"},{"type":"note","text":"Nomor opsional: 051 terbitan berseri umum berbahasa Indonesia, terbitan berkala umum berbahasa Indonesia."},{"type":"note","text":"Majalah berbahasa Indonesia, jurnal berbahasa Indonesia, buletin berbahasa Indonesia masuk ke kelas ini."},{"type":"note","text":"Begitu juga indeks umum berbahasa Indonesia."},{"type":"note","text":"Berdasarkan instruksi Jadwal DDC Edisi 23 Volume 2 halaman 79 Opsi C nomor 051 dapat digunakan untuk terbitan berseri umum dalam bahasa"},{"type":"note","text":"tertentu termasuk terbitan berseri umum berbahasa Indonesia dan apabila nomor 051 digunakan untuk terbitan berseri umum berbahasa Indonesia"},{"type":"note","text":"maka kelaskan terbitan berseri umum berbahasa Inggris Amerika di nomor 052."},{"type":"note","text":"Lebih direkomendasikan menggunakan 059.99221 untuk terbitan berseri umum berbahasa Indonesia."}]'::jsonb,
            '[{"pdf_file":"Kelas 050-059.pdf","pdf_page":7,"raw_title":"059.99221 Terbitan Berseri Umum Berbahasa Indonesia, Terbitan Berkala Umum Berbahasa Indonesia"}]'::jsonb,
            7,
            'Terbitan Berseri Umum Berbahasa Slavia
Nomor opsional: 051 terbitan berseri umum berbahasa Indonesia, terbitan berkala umum berbahasa Indonesia.
Majalah berbahasa Indonesia, jurnal berbahasa Indonesia, buletin berbahasa Indonesia masuk ke kelas ini.
Begitu juga indeks umum berbahasa Indonesia.
Berdasarkan instruksi Jadwal DDC Edisi 23 Volume 2 halaman 79 Opsi C nomor 051 dapat digunakan untuk terbitan berseri umum dalam bahasa
tertentu termasuk terbitan berseri umum berbahasa Indonesia dan apabila nomor 051 digunakan untuk terbitan berseri umum berbahasa Indonesia
maka kelaskan terbitan berseri umum berbahasa Inggris Amerika di nomor 052.
Lebih direkomendasikan menggunakan 059.99221 untuk terbitan berseri umum berbahasa Indonesia.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '059.99222'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '059.99222',
            'Terbitan Berseri Berbahasa Jawa',
            NULL,
            '059.99222 Terbitan Berseri Berbahasa Jawa',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '059' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Terbitan Berseri Umum Berbahasa Slavia"},{"type":"scope_note","text":"Kelaskan terbitan berseri berbahasa Betawi, terbitan berseri umum berbahasa Osing."},{"type":"note","text":"Begitu juga majalah berbahasa Jawa, jurnal berbahasa Jawa, buletin berbahasa Jawa."},{"type":"note","text":"Begitu juga majalah berbahasa Betawi, jurnal berbahasa Betawi, buletin berbahasa Betawi."},{"type":"note","text":"Begitu juga majalah berbahasa Osing, jurnal erbahasa Osing, buletin berbahasa Osing."}]'::jsonb,
            '[{"pdf_file":"Kelas 050-059.pdf","pdf_page":7,"raw_title":"059.99222 Terbitan Berseri Berbahasa Jawa"}]'::jsonb,
            7,
            'Terbitan Berseri Umum Berbahasa Slavia
Kelaskan terbitan berseri berbahasa Betawi, terbitan berseri umum berbahasa Osing.
Begitu juga majalah berbahasa Jawa, jurnal berbahasa Jawa, buletin berbahasa Jawa.
Begitu juga majalah berbahasa Betawi, jurnal berbahasa Betawi, buletin berbahasa Betawi.
Begitu juga majalah berbahasa Osing, jurnal erbahasa Osing, buletin berbahasa Osing.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '059.992232'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '059.992232',
            'Terbitan Berseri Umum Berbahasa Sunda',
            NULL,
            '059.992232 Terbitan Berseri Umum Berbahasa Sunda',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '059' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Terbitan Berseri Umum Berbahasa Slavia"},{"type":"note","text":"Terbitan berseri berbahasa Baduy masuk ke kelas ini."},{"type":"note","text":"Begitu juga majalah berbahasa Sunda, jurnal berbahasa Sunda, buletin berbahasa Sunda."},{"type":"note","text":"Begitu juga majalah berbahasa Baduy, jurnal berbahasa Baduy, buletin berbahasa Baduy."}]'::jsonb,
            '[{"pdf_file":"Kelas 050-059.pdf","pdf_page":7,"raw_title":"059.992232 Terbitan Berseri Umum Berbahasa Sunda"}]'::jsonb,
            7,
            'Terbitan Berseri Umum Berbahasa Slavia
Terbitan berseri berbahasa Baduy masuk ke kelas ini.
Begitu juga majalah berbahasa Sunda, jurnal berbahasa Sunda, buletin berbahasa Sunda.
Begitu juga majalah berbahasa Baduy, jurnal berbahasa Baduy, buletin berbahasa Baduy.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '059.992234'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '059.992234',
            'Terbitan Berseri Umum Berbahasa Madura',
            NULL,
            '059.992234 Terbitan Berseri Umum Berbahasa Madura',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '059' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Terbitan Berseri Umum Berbahasa Slavia"},{"type":"note","text":"Begitu juga majalah erbahasa Madura, jurnal berbahasa Madura, buletin berbahasa Madura."}]'::jsonb,
            '[{"pdf_file":"Kelas 050-059.pdf","pdf_page":7,"raw_title":"059.992234 Terbitan Berseri Umum Berbahasa Madura"}]'::jsonb,
            7,
            'Terbitan Berseri Umum Berbahasa Slavia
Begitu juga majalah erbahasa Madura, jurnal berbahasa Madura, buletin berbahasa Madura.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '059.992238'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '059.992238',
            'Terbitan Berseri Umum Berbahasa Bali',
            NULL,
            '059.992238 Terbitan Berseri Umum Berbahasa Bali',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '059' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Terbitan Berseri Umum Berbahasa Slavia"},{"type":"note","text":"Terbitan berseri umum berbahasa Sasak masuk ke kelas ini."},{"type":"note","text":"Begitu juga majalah berbahasa Bali, jurnal berbahasa Bali, buletin berbahasa Bali."},{"type":"note","text":"Begitu juga majalah berbahasa Sasak, jurnal berbahasa Sasak, buletin berbahasa Sasak."}]'::jsonb,
            '[{"pdf_file":"Kelas 050-059.pdf","pdf_page":7,"raw_title":"059.992238 Terbitan Berseri Umum Berbahasa Bali"}]'::jsonb,
            7,
            'Terbitan Berseri Umum Berbahasa Slavia
Terbitan berseri umum berbahasa Sasak masuk ke kelas ini.
Begitu juga majalah berbahasa Bali, jurnal berbahasa Bali, buletin berbahasa Bali.
Begitu juga majalah berbahasa Sasak, jurnal berbahasa Sasak, buletin berbahasa Sasak.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '059.99224'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '059.99224',
            'Terbitan Berseri Umum dalam Bahasa-bahasa Sumatera',
            NULL,
            '059.99224 Terbitan Berseri Umum dalam Bahasa-bahasa Sumatera',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '059' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Terbitan Berseri Umum Berbahasa Slavia"},{"type":"note","text":"Begitu juga majalah dalam bahasa-bahasa Sumatera, jurnal dalam bahasa-bahasa Sumatera, buletin dalam bahasa-bahasa Sumatera."}]'::jsonb,
            '[{"pdf_file":"Kelas 050-059.pdf","pdf_page":8,"raw_title":"059.99224 Terbitan Berseri Umum dalam Bahasa-bahasa Sumatera"}]'::jsonb,
            8,
            'Terbitan Berseri Umum Berbahasa Slavia
Begitu juga majalah dalam bahasa-bahasa Sumatera, jurnal dalam bahasa-bahasa Sumatera, buletin dalam bahasa-bahasa Sumatera.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '059.992242'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '059.992242',
            'Terbitan Berseri Umum Berbahasa Aceh',
            NULL,
            '059.992242 Terbitan Berseri Umum Berbahasa Aceh',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '059.99224' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Terbitan Berseri Umum Berbahasa Slavia"},{"type":"note","text":"Begitu juga majalah berbahasa Aceh, jurnal berbahasa Aceh, buletin berbahasa Aceh."}]'::jsonb,
            '[{"pdf_file":"Kelas 050-059.pdf","pdf_page":8,"raw_title":"059.992242 Terbitan Berseri Umum Berbahasa Aceh"}]'::jsonb,
            8,
            'Terbitan Berseri Umum Berbahasa Slavia
Begitu juga majalah berbahasa Aceh, jurnal berbahasa Aceh, buletin berbahasa Aceh.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '059.992244'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '059.992244',
            'Terbitan Berseri Umum Berbahasa Minangkabau',
            NULL,
            '059.992244 Terbitan Berseri Umum Berbahasa Minangkabau',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '059.99224' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Terbitan Berseri Umum Berbahasa Slavia"},{"type":"note","text":"Terbitan berseri umum berbahasa Minang masuk ke kelas ini."},{"type":"note","text":"Begitu juga majalah berbahasa Minang, jurnal berbahasa Minang, buletin berbahasa Minang."}]'::jsonb,
            '[{"pdf_file":"Kelas 050-059.pdf","pdf_page":8,"raw_title":"059.992244 Terbitan Berseri Umum Berbahasa Minangkabau"}]'::jsonb,
            8,
            'Terbitan Berseri Umum Berbahasa Slavia
Terbitan berseri umum berbahasa Minang masuk ke kelas ini.
Begitu juga majalah berbahasa Minang, jurnal berbahasa Minang, buletin berbahasa Minang.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '059.992246'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '059.992246',
            'Terbitan Berseri Umum dalam Bahasa-bahasa Batak',
            NULL,
            '059.992246 Terbitan Berseri Umum dalam Bahasa-bahasa Batak',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '059.99224' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Terbitan Berseri Umum Berbahasa Slavia"},{"type":"note","text":"Begitu juga majalah dalam bahasa-bahasa Batak, jurnal dalam bahasa-bahasa Batak, buletin dalam bahasa-bahasa Batak."}]'::jsonb,
            '[{"pdf_file":"Kelas 050-059.pdf","pdf_page":8,"raw_title":"059.992246 Terbitan Berseri Umum dalam Bahasa-bahasa Batak"}]'::jsonb,
            8,
            'Terbitan Berseri Umum Berbahasa Slavia
Begitu juga majalah dalam bahasa-bahasa Batak, jurnal dalam bahasa-bahasa Batak, buletin dalam bahasa-bahasa Batak.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '059.9922462'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '059.9922462',
            'Terbitan Berseri Umum Berbahasa Batak Toba',
            NULL,
            '059.9922462 Terbitan Berseri Umum Berbahasa Batak Toba',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '059.992246' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Terbitan Berseri Umum Berbahasa Slavia"},{"type":"note","text":"Begitu juga majalah berbahasa Batak Toba, jurnal berbahasa Batak Toba, buletin berbahasa Batak Toba."}]'::jsonb,
            '[{"pdf_file":"Kelas 050-059.pdf","pdf_page":8,"raw_title":"059.9922462 Terbitan Berseri Umum Berbahasa Batak Toba"}]'::jsonb,
            8,
            'Terbitan Berseri Umum Berbahasa Slavia
Begitu juga majalah berbahasa Batak Toba, jurnal berbahasa Batak Toba, buletin berbahasa Batak Toba.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '059.9922466'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '059.9922466',
            'Terbitan Berseri Umum Berbahasa Batak Dairi',
            NULL,
            '059.9922466 Terbitan Berseri Umum Berbahasa Batak Dairi',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '059.992246' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Terbitan Berseri Umum Berbahasa Slavia"},{"type":"note","text":"Terbitan berseri umum berbahasa Pakpak masuk ke kelas ini."},{"type":"note","text":"Begitu juga majalah berbahasa Batak Dairi, jurnal berbahasa Batak Dairi, buletin berbahasa Batak Dairi."},{"type":"note","text":"Begitu juga majalah berbahasa Pakpak, jurnal berbahasa Pakpak, buletin berbahasa Pakpak."}]'::jsonb,
            '[{"pdf_file":"Kelas 050-059.pdf","pdf_page":8,"raw_title":"059.9922466 Terbitan Berseri Umum Berbahasa Batak Dairi"}]'::jsonb,
            8,
            'Terbitan Berseri Umum Berbahasa Slavia
Terbitan berseri umum berbahasa Pakpak masuk ke kelas ini.
Begitu juga majalah berbahasa Batak Dairi, jurnal berbahasa Batak Dairi, buletin berbahasa Batak Dairi.
Begitu juga majalah berbahasa Pakpak, jurnal berbahasa Pakpak, buletin berbahasa Pakpak.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '059.992248'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '059.992248',
            'Terbitan Berseri Umum Berbahasa Lampung',
            NULL,
            '059.992248 Terbitan Berseri Umum Berbahasa Lampung',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '059.99224' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Terbitan Berseri Umum Berbahasa Slavia"},{"type":"note","text":"Begitu juga majalah berbahasa Lampung, jurnal berbahasa Lampung, buletin berbahasa Lampung."}]'::jsonb,
            '[{"pdf_file":"Kelas 050-059.pdf","pdf_page":8,"raw_title":"059.992248 Terbitan Berseri Umum Berbahasa Lampung"}]'::jsonb,
            8,
            'Terbitan Berseri Umum Berbahasa Slavia
Begitu juga majalah berbahasa Lampung, jurnal berbahasa Lampung, buletin berbahasa Lampung.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '059.99225'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '059.99225',
            'Terbitan Berseri Umum dalam Bahasa-bahasa Kalimantan',
            NULL,
            '059.99225 Terbitan Berseri Umum dalam Bahasa-bahasa Kalimantan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '059' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Terbitan Berseri Umum Berbahasa Slavia"},{"type":"note","text":"Terbitan berseri berbahasa Dayak, Serawak, Sabah, dan Brunei masuk ke kelas ini."},{"type":"note","text":"Begitu juga majalah dalam bahasa-bahasa Kalimantan, jurnal dalam bahasa-bahsa Kalimantan, buletin dalam bahasa-bahasa Kalimantan."}]'::jsonb,
            '[{"pdf_file":"Kelas 050-059.pdf","pdf_page":8,"raw_title":"059.99225 Terbitan Berseri Umum dalam Bahasa-bahasa Kalimantan"}]'::jsonb,
            8,
            'Terbitan Berseri Umum Berbahasa Slavia
Terbitan berseri berbahasa Dayak, Serawak, Sabah, dan Brunei masuk ke kelas ini.
Begitu juga majalah dalam bahasa-bahasa Kalimantan, jurnal dalam bahasa-bahsa Kalimantan, buletin dalam bahasa-bahasa Kalimantan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '059.992256'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '059.992256',
            'Terbitan Berseri Umum Berbahasa Banjar',
            NULL,
            '059.992256 Terbitan Berseri Umum Berbahasa Banjar',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '059.99225' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Terbitan Berseri Umum Berbahasa Slavia"},{"type":"note","text":"Begitu juga majalah berbahasa Banjar, jurnal berbahasa Banjar, buletin berbahasa Banjar."}]'::jsonb,
            '[{"pdf_file":"Kelas 050-059.pdf","pdf_page":9,"raw_title":"059.992256 Terbitan Berseri Umum Berbahasa Banjar"}]'::jsonb,
            9,
            'Terbitan Berseri Umum Berbahasa Slavia
Begitu juga majalah berbahasa Banjar, jurnal berbahasa Banjar, buletin berbahasa Banjar.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '059.99226'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '059.99226',
            'Terbitan Berseri Umum dalam Bahasa-bahasa Sulawesi',
            NULL,
            '059.99226 Terbitan Berseri Umum dalam Bahasa-bahasa Sulawesi',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '059' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Terbitan Berseri Umum Berbahasa Slavia"},{"type":"note","text":"Begitu juga majalah dalam bahasa-bahasa Sulawesi, jurnal dalam bahasa-bahasa Sulawesi, buletin dalam bahasa-bahasa Sulawesi."}]'::jsonb,
            '[{"pdf_file":"Kelas 050-059.pdf","pdf_page":9,"raw_title":"059.99226 Terbitan Berseri Umum dalam Bahasa-bahasa Sulawesi"}]'::jsonb,
            9,
            'Terbitan Berseri Umum Berbahasa Slavia
Begitu juga majalah dalam bahasa-bahasa Sulawesi, jurnal dalam bahasa-bahasa Sulawesi, buletin dalam bahasa-bahasa Sulawesi.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '059.992262'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '059.992262',
            'Terbitan Berseri Umum Berbahasa Bugis',
            NULL,
            '059.992262 Terbitan Berseri Umum Berbahasa Bugis',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '059.99226' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Terbitan Berseri Umum Berbahasa Slavia"},{"type":"note","text":"Begitu juga majalah berbahasa Bugis, jurnal berbahasa Bugis, buletin berbahasa Bugis."}]'::jsonb,
            '[{"pdf_file":"Kelas 050-059.pdf","pdf_page":9,"raw_title":"059.992262 Terbitan Berseri Umum Berbahasa Bugis"}]'::jsonb,
            9,
            'Terbitan Berseri Umum Berbahasa Slavia
Begitu juga majalah berbahasa Bugis, jurnal berbahasa Bugis, buletin berbahasa Bugis.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '069.09598'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '069.09598',
            'Sejarah Museum di Indonesia, Museum Indonesia, Biografi Tokoh Museum Indonesia',
            NULL,
            '069.09598 Sejarah Museum di Indonesia, Museum Indonesia, Biografi Tokoh Museum Indonesia',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '069.09' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Museologi"},{"type":"note","text":"Tambahkan pada nomor dasar 069.09 dari Tabel 2 Perluasan Wilayah Indonesia."},{"type":"example","text":"Contoh: sejarah museum di Indonesia 069.09598, museum di Jakarta 069.0959822, biografi tokoh museum dari Jawa Timur"},{"type":"note","text":"069.0959828."}]'::jsonb,
            '[{"pdf_file":"Kelas 060-069.pdf","pdf_page":4,"raw_title":"069.09598 Sejarah Museum di Indonesia, Museum Indonesia, Biografi Tokoh Museum Indonesia"}]'::jsonb,
            4,
            'Museologi
Tambahkan pada nomor dasar 069.09 dari Tabel 2 Perluasan Wilayah Indonesia.
Contoh: sejarah museum di Indonesia 069.09598, museum di Jakarta 069.0959822, biografi tokoh museum dari Jawa Timur
069.0959828.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '070.43092'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '070.43092',
            'Reporter',
            NULL,
            '070.43092 Reporter',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '070.43' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Media Berita, Jurnalisme, Penerbitan"}]'::jsonb,
            '[{"pdf_file":"Kelas 070-079.pdf","pdf_page":3,"raw_title":"070.43092 Reporter"}]'::jsonb,
            3,
            'Media Berita, Jurnalisme, Penerbitan'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '070.4332'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '070.4332',
            'Reportase Internasional, Berita Internasional',
            NULL,
            '070.4332 Reportase Internasional, Berita Internasional',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '070.433' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Media Berita, Jurnalisme, Penerbitan"},{"type":"note","text":"Reportase luar negeri, berita luar negeri masuk ke kelas ini."}]'::jsonb,
            '[{"pdf_file":"Kelas 070-079.pdf","pdf_page":3,"raw_title":"070.4332 Reportase Internasional, Berita Internasional"}]'::jsonb,
            3,
            'Media Berita, Jurnalisme, Penerbitan
Reportase luar negeri, berita luar negeri masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '070.4333'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '070.4333',
            'Reportase Perang, Berita Perang',
            NULL,
            '070.4333 Reportase Perang, Berita Perang',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '070.433' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Media Berita, Jurnalisme, Penerbitan"}]'::jsonb,
            '[{"pdf_file":"Kelas 070-079.pdf","pdf_page":3,"raw_title":"070.4333 Reportase Perang, Berita Perang"}]'::jsonb,
            3,
            'Media Berita, Jurnalisme, Penerbitan'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '070.51092'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '070.51092',
            'Editor Penerbit',
            NULL,
            '070.51092 Editor Penerbit',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '070.5' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Media Berita, Jurnalisme, Penerbitan"}]'::jsonb,
            '[{"pdf_file":"Kelas 070-079.pdf","pdf_page":3,"raw_title":"070.51092 Editor Penerbit"}]'::jsonb,
            3,
            'Media Berita, Jurnalisme, Penerbitan'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '085.9982'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '085.9982',
            'Kumpulan Koleksi Umum Berbahasa Sardinia',
            NULL,
            '085.9982 Kumpulan Koleksi Umum Berbahasa Sardinia',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '085.99' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kumpulan Koleksi Umum"}]'::jsonb,
            '[{"pdf_file":"Kelas 080-089.pdf","pdf_page":3,"raw_title":"085.9982 Kumpulan Koleksi Umum Berbahasa Sardinia"}]'::jsonb,
            3,
            'Kumpulan Koleksi Umum'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '085.9984'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '085.9984',
            'Kumpulan Koleksi Umum Berbahasa Korsica',
            NULL,
            '085.9984 Kumpulan Koleksi Umum Berbahasa Korsica',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '085.99' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kumpulan Koleksi Umum"}]'::jsonb,
            '[{"pdf_file":"Kelas 080-089.pdf","pdf_page":3,"raw_title":"085.9984 Kumpulan Koleksi Umum Berbahasa Korsica"}]'::jsonb,
            3,
            'Kumpulan Koleksi Umum'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '089.99221'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '089.99221',
            'Kumpulan Koleksi Umum Berbahasa Indonesia',
            NULL,
            '089.99221 Kumpulan Koleksi Umum Berbahasa Indonesia',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '089' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kumpulan Koleksi Umum Berbahasa Spanyol, Portugis, Galisia"},{"type":"note","text":"Nomor opsional: 081 kumpulan koleksi umum berbahasa Indonesia."},{"type":"note","text":"Berdasarkan instruksi Jadwal DDC Edisi 23 Volume 2 halaman 96 Opsi C nomor 081 dapat digunakan untuk kumpulan koleksi umum"},{"type":"note","text":"dalam bahasa tertentu termasuk kumpulan koleksi umum berbahasa Indonesia dan apabila nomor 081 digunakan untuk kumpulan"},{"type":"note","text":"koleksi umum berbahasa Indonesia maka kelaskan kumpulan koleksi umum berbahasa Inggris Amerika di nomor 082."},{"type":"note","text":"Lebih direkomendasikan menggunakan 089.99221 untuk kumpulan koleksi umum berbahasa Indonesia."}]'::jsonb,
            '[{"pdf_file":"Kelas 080-089.pdf","pdf_page":6,"raw_title":"089.99221 Kumpulan Koleksi Umum Berbahasa Indonesia"}]'::jsonb,
            6,
            'Kumpulan Koleksi Umum Berbahasa Spanyol, Portugis, Galisia
Nomor opsional: 081 kumpulan koleksi umum berbahasa Indonesia.
Berdasarkan instruksi Jadwal DDC Edisi 23 Volume 2 halaman 96 Opsi C nomor 081 dapat digunakan untuk kumpulan koleksi umum
dalam bahasa tertentu termasuk kumpulan koleksi umum berbahasa Indonesia dan apabila nomor 081 digunakan untuk kumpulan
koleksi umum berbahasa Indonesia maka kelaskan kumpulan koleksi umum berbahasa Inggris Amerika di nomor 082.
Lebih direkomendasikan menggunakan 089.99221 untuk kumpulan koleksi umum berbahasa Indonesia.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    RAISE NOTICE 'SUKSES IMPOR DDC 000-099: % entri baru tersimpan, % entri dilewati.', v_inserted_count, v_skipped_count;

    RAISE NOTICE 'Bagian 3 (Entri 457-685) BERHASIL DIIMPOR (Diunggah: %, Dilewati: %).', v_inserted_count, v_skipped_count;
END $$;
